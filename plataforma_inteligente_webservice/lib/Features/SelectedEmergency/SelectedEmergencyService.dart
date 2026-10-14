import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/ApiConfig.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/SecureStorage.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';

class SelectedEmergencyService {
  /// Busca os detalhes completos de uma ocorrência pelo ID.
  Future<NovaEmergenciaModel> getEmergencyById(String id) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/$id');
    final token = await SecureStorage.getToken();

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = jsonDecode(utf8.decode(response.bodyBytes));
        return NovaEmergenciaModel.fromJson(json);
      } else {
        throw Exception('Erro ao buscar emergência #$id: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Falha na comunicação ao buscar emergência #$id: $e');
    }
  }

  Future<List<NovaEmergenciaModel>> getCobrancas(String id) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/$id/cobrancas');
    final token = await SecureStorage.getToken();

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty)
        'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final List<dynamic> json =
          jsonDecode(utf8.decode(response.bodyBytes));

        return json
          .map((item) => NovaEmergenciaModel.fromJson(
            Map<String, dynamic>.from(item),
          ))
          .toList();
      } else {
        throw Exception(
          'Erro ao buscar cobranças da emergência #$id: ${response.statusCode}'
        );
      }
    } catch (e) {
      throw Exception('Falha ao buscar cobranças: $e');
    }
  }

  /// Busca a solicitação de desistência associada a uma ocorrência.
  Future<NovaEmergenciaModel?> getDesistencia(String id) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/$id/desistencia');
    final token = await SecureStorage.getToken();

    final headers = {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty)
        'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.get(url, headers: headers);

      print('[DESISTENCIA] URL: $url');
      print('[DESISTENCIA] HTTP: ${response.statusCode}');
      print('[DESISTENCIA] BODY: ${utf8.decode(response.bodyBytes)}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> json =
            jsonDecode(utf8.decode(response.bodyBytes));

        return NovaEmergenciaModel.fromJson(json);
      }

      if (response.statusCode == 404) {
        return null;
      }

      throw Exception(
        'Erro ao buscar desistência da emergência #$id: ${response.statusCode}',
      );
    } catch (e) {
      throw Exception('Falha ao buscar desistência: $e');
    }
  }
}