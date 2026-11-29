import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/ApiConfig.dart';

class NovaEmergenciaTarmService {
  /// Registra uma nova emergência criada pelo TARM no backend.
  Future<Map<String, dynamic>> registrarEmergencia({
    String? token,
    String? tipoLigacao,
    required Map<String, dynamic> solicitante,
    required Map<String, dynamic> localizacao,
    required Map<String, dynamic> triagemTarm,
    Map<String, dynamic>? cancelamento,
    String? ocorrenciaAssociadaId,
    String? motivoDesistencia,
    String? id,
  }) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence');

    final body = jsonEncode({
      if (tipoLigacao != null)
        'tipoLigacao': tipoLigacao,
      'solicitante': solicitante,
      'localizacao': localizacao,
      'triagemTarm': triagemTarm,
      if (cancelamento != null)
        'cancelamento': cancelamento,
      if (ocorrenciaAssociadaId != null)
        'ocorrenciaAssociadaId': ocorrenciaAssociadaId,
      if (motivoDesistencia != null)
        'motivoDesistencia': motivoDesistencia,
      if (id != null) 'id': id,
    });

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.post(url, headers: headers, body: body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      } else {
        throw Exception(
          'Erro ao registrar emergência: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Falha na comunicação ao registrar emergência: $e');
    }
  }

  /// Busca as ocorrências cadastradas (opcionalmente filtrando por status).
  Future<List<Map<String, dynamic>>> listarEmergencias({
    String? token,
    String? status,
  }) async {
    final query = status != null ? '?status=$status' : '';
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence$query');

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final List<dynamic> list = jsonDecode(utf8.decode(response.bodyBytes));
        return list.cast<Map<String, dynamic>>();
      } else {
        throw Exception(
          'Erro ao listar emergências: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Falha na comunicação ao listar emergências: $e');
    }
  }

  /// Busca os detalhes de uma ocorrência específica pelo seu ID.
  Future<Map<String, dynamic>> buscarPorId(
    String id, {
    String? token,
  }) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/$id');

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      } else {
        throw Exception(
          'Erro ao buscar emergência #$id: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Falha ao buscar emergência #$id: $e');
    }
  }

  /// Pesquisa ocorrências por tipo (telefone, nome, logradouro) e query.
  Future<List<Map<String, dynamic>>> buscarEmergencias({
    String? token,
    required String tipo,
    required String query,
  }) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/occurrence/search').replace(
      queryParameters: {
        'tipo': tipo,
        'query': query,
      },
    );

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(uri, headers: headers);
      if (response.statusCode == 200) {
        final List<dynamic> list = jsonDecode(utf8.decode(response.bodyBytes));
        return list.cast<Map<String, dynamic>>();
      } else {
        throw Exception(
          'Erro ao pesquisar emergências: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Falha ao pesquisar emergências: $e');
    }
  }

  Future<Map<String, dynamic>> reservarId({
    String? token,
  }) async {
    final url = Uri.parse(
      '${ApiConfig.baseUrl}/occurrence/reservar-id',
    );

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        if (token != null && token.isNotEmpty)
          'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(
        utf8.decode(response.bodyBytes),
      ) as Map<String, dynamic>;
    }

    throw Exception(
      'Erro ao reservar ID: ${response.statusCode} - ${response.body}',
    );
  }

  Future<void> descartarId({
    required String id,
    String? token,
  }) async {
    final url = Uri.parse(
      '${ApiConfig.baseUrl}/occurrence/reservar-id/$id',
    );

    final response = await http.delete(
      url,
      headers: {
        if (token != null && token.isNotEmpty)
          'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode != 204) {
      throw Exception('Erro ao descartar ID: ${response.statusCode}');
    }
  }
}
