import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../DesingSystem/Core/ApiConfig.dart';
import '../../DesingSystem/Core/SecureStorage.dart';
import '../../DesingSystem/Models/EmergenciaModel.dart';
import '../NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';

class ActiveEmergencieService {
  /// Busca a lista de emergências ativas direto da API do backend.
  Future<List<EmergenciaModel>> fetchEmergencias({bool forceEmpty = false}) async {
    if (forceEmpty) return [];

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
        return list.map((item) {
          final id = (item['id'] ?? '').toString();
          final numero = (item['numeroEmergencia'] ?? id).toString();
          final triagem = item['triagemTarm'] is Map ? item['triagemTarm'] as Map : null;
          final apelido = (triagem?['apelido'] ?? item['apelido'] ?? item['emergencyMotive'] ?? 'Não informado').toString();
          final tipoLigacao = (item['tipoLigacao'] ?? 'ATENDIMENTO').toString();
          final status = StatusEmergencia.fromString(item['status']?.toString())?.label ?? 'Com o TARM';

          return EmergenciaModel(
            id: id,
            numero: numero,
            apelido: apelido,
            tipoLigacao: tipoLigacao,
            status: status,
          );
        }).toList();
      } else {
        throw Exception(
          'Erro ao buscar emergências ativas: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Falha na comunicação ao buscar emergências ativas: $e');
    }
  }
}