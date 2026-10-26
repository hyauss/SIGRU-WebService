import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../DesingSystem/Core/ApiConfig.dart';
import '../../../DesingSystem/Core/SecureStorage.dart';
import 'Models/PainelEmergencyModel.dart';
import 'Models/PainelResourceModel.dart';
import '../AmbulanciaService.dart';

class PainelPrincipalService {
  final AmbulanciaService _ambulanciaService;

  PainelPrincipalService({AmbulanciaService? ambulanciaService})
    : _ambulanciaService = ambulanciaService ?? AmbulanciaService();

  Future<List<PainelEmergencyModel>> fetchUnassignedEmergencies() async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence?status=AGUARDANDO_DESPACHO');
    final token = await SecureStorage.getToken();

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final List<dynamic> list = jsonDecode(utf8.decode(response.bodyBytes));
        return list
            .map((item) => _mapOccurrenceToEmergency(Map<String, dynamic>.from(item)))
            .toList();
      } else {
        throw Exception(
          'Erro ao buscar emergências não empenhadas: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Falha ao comunicar com o servidor de ocorrências: $e');
    }
  }

  Future<List<PainelEmergencyModel>> fetchAssignedEmergencies() async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/ativas');
    final token = await SecureStorage.getToken();

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final List<dynamic> list = jsonDecode(utf8.decode(response.bodyBytes));
        return list
            .map((item) => Map<String, dynamic>.from(item))
            .where((item) {
              final rawStatus = (item['status'] ?? '').toString().toUpperCase();
              if ({
                'FINALIZADA',
                'ATENDIMENTO_REALIZADO',
                'CANCELADA',
                'DESISTENCIA',
                'ATENDIDO_POR_OUTRO_ORGAO',
              }.contains(rawStatus)) {
                return false;
              }
              final despacho = item['despacho'];
              final ambulanceId = (item['ambulanceID'] ?? '').toString();
              return rawStatus == 'EM_ATENDIMENTO' ||
                  rawStatus == 'EM_TRANSPORTE' ||
                  rawStatus == 'NO_HOSPITAL' ||
                  (despacho is Map &&
                      despacho['ambulanciaId'] != null &&
                      despacho['ambulanciaId'].toString().isNotEmpty) ||
                  ambulanceId.isNotEmpty;
            })
            .map(_mapOccurrenceToEmergency)
            .toList();
      } else {
        throw Exception(
          'Erro ao buscar emergências empenhadas: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Falha ao comunicar com o servidor de ocorrências: $e');
    }
  }

  Future<List<PainelResourceModel>> fetchResources() async {
    return _ambulanciaService.buscarAmbulancias();
  }

  Future<void> releaseAmbulance(String occurrenceId) async {
    final url = Uri.parse(
      '${ApiConfig.baseUrl}/occurrence/$occurrenceId/liberar-ambulancia',
    );

    final token = await SecureStorage.getToken();

    final response = await http.patch(
      url,
      headers: {
        'Content-Type': 'application/json',
        if (token != null && token.isNotEmpty)
          'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        'Erro ao liberar ambulância: ${response.statusCode} - ${response.body}',
      );
    }
  }

  Future<PainelEmergencyModel> assignEmergency(
    PainelEmergencyModel emergency,
    PainelResourceModel resource,
  ) async {
    final emergencyId = emergency.idParaDetalhes;
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/$emergencyId/despacho');
    final token = await SecureStorage.getToken();

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    final recursoIdentificador = (resource.placa.isNotEmpty && resource.placa != 'Não informado')
        ? resource.placa
        : resource.nome;

    final body = jsonEncode({
      'ambulanciaId': recursoIdentificador,
      'horarioDespacho': DateTime.now().toIso8601String(),
    });

    try {
      final response = await http.put(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(utf8.decode(response.bodyBytes));
        return _mapOccurrenceToEmergency(data);
      } else {
        throw Exception('Erro ao despachar ambulância: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Falha ao comunicar com o servidor para despacho: $e');
    }
  }

  PainelEmergencyModel _mapOccurrenceToEmergency(Map<String, dynamic> item) {
    final id = (item['id'] ?? item['_id'] ?? '').toString();
    final numero = (item['numeroEmergencia'] ?? (id.length > 8 ? id.substring(id.length - 8) : id)).toString();

    final triagem = item['triagemTarm'] is Map ? item['triagemTarm'] as Map<String, dynamic> : null;
    final localizacao = item['localizacao'] is Map ? item['localizacao'] as Map<String, dynamic> : null;
    final regulacao = item['regulacaoMedica'] is Map ? item['regulacaoMedica'] as Map<String, dynamic> : null;
    final despacho = item['despacho'] is Map ? item['despacho'] as Map<String, dynamic> : null;

    final gravidade = (regulacao?['classificacaoRisco'] ??
          item['classificacaoRisco'] ??
          'NAO_INFORMADA')
      .toString()
      .trim()
      .toUpperCase();

    final apelido = (triagem?['apelido'] ??
            item['apelido'] ??
            item['emergencyMotive'] ??
            'Não informado')
        .toString();

    final municipio = (localizacao?['municipio'] ??
            localizacao?['cidade'] ??
            item['municipio'] ??
            'Não informado')
        .toString();
    final bairro = (localizacao?['bairro'] ?? item['bairro'] ?? 'Não informado').toString();

    final recurso = (despacho?['ambulanciaId'] ?? item['ambulanceID'] ?? '—').toString();
    final recursoSolicitado = (regulacao?['tipoAmbulancia'] ??
          item['recursoSolicitado'] ??
          'Não informado')
      .toString();

    final logradouro = (localizacao?['logradouro'] ??
            localizacao?['endereco'] ??
            item['logradouro'] ??
            item['address'] ??
            'Não informado')
        .toString();
    final numeroEndereco = (localizacao?['numero'] ?? item['numeroEndereco'] ?? 'S/N').toString();
    final pontoReferenciaLocal = (localizacao?['referenciaLocal'] ??
            localizacao?['referencia'] ??
            item['pontoReferenciaLocal'] ??
            'Não informado')
        .toString();
    final avenidaProximaConhecida = (localizacao?['avenidaProxima'] ??
            item['avenidaProximaConhecida'] ??
            'Não informado')
        .toString();
    final pontoReferenciaAvenida = (localizacao?['referenciaAvenida'] ??
            item['pontoReferenciaAvenida'] ??
            'Não informado')
        .toString();

    final rawStatus = (item['status'] ?? '').toString();
    final status = _mapStatusEmergencia(rawStatus);

    final hospitalUpa = (despacho?['hospitalId'] ??
            regulacao?['hospital'] ??
            item['hospital'] ??
            'Não informado')
        .toString();

    final tipoLigacao = (item['tipoLigacao'] ?? '').toString().toUpperCase();
    final bool hasCobrancaAlerta = item['hasCobranca'] == true ||
        tipoLigacao.contains('COBRANCA') ||
        tipoLigacao.contains('COBRANÇA');

    final lat = (localizacao?['latitude'] ?? item['latitude'] ?? 'Não informado').toString();
    final long = (localizacao?['longitude'] ?? item['longitude'] ?? 'Não informado').toString();

    return PainelEmergencyModel(
      id: id,
      numero: numero,
      gravidade: gravidade,
      apelido: apelido,
      municipio: municipio,
      bairro: bairro,
      recurso: recurso,
      recursoSolicitado: recursoSolicitado,
      logradouro: logradouro,
      numeroEndereco: numeroEndereco,
      pontoReferenciaLocal: pontoReferenciaLocal,
      avenidaProximaConhecida: avenidaProximaConhecida,
      pontoReferenciaAvenida: pontoReferenciaAvenida,
      status: status,
      hospitalUpa: hospitalUpa,
      hasCobrancaAlerta: hasCobrancaAlerta,
      latitude: lat,
      longitude: long,
    );
  }

  String _mapStatusEmergencia(String raw) {
    switch (raw.toUpperCase()) {
      case 'AGUARDANDO_DESPACHO':
        return 'Aguardando empenho';
      case 'EM_ATENDIMENTO':
        return 'Em atendimento';
      case 'EM_TRANSPORTE':
        return 'Em deslocamento até o hospital';
      case 'NO_HOSPITAL':
        return 'Aguardando vaga no hospital';
      case 'EM_REGULACAO':
        return 'Com o MR';
      case 'EM_TRIAGEM':
      case 'ABERTA':
        return 'Com o TARM';
      case 'FINALIZADA':
        return 'Finalizado';
      case 'CANCELADA':
        return 'Cancelado';
      default:
        return raw.isNotEmpty ? raw : 'Aguardando empenho';
    }
  }
}
