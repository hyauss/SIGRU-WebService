import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/ApiConfig.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/SecureStorage.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyService.dart';

class DefiniriCondutaMrService {
    final SelectedEmergencyService _selectedEmergencyService =
        SelectedEmergencyService();

    Future<NovaEmergenciaModel> buscarEmergencia(String id) {
        return _selectedEmergencyService.getEmergencyById(id);
    }
    
    Future<void> definirConduta({
      required String conduta,
      required String hospital,
      required String id,
    }) async {
      final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/conduta/$id');

      final token = await SecureStorage.getToken();

      try {
        final response = await http.put(
          url,
          headers: {
            'Content-Type': 'application/json',
            if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
          },
          body: jsonEncode({'conclusionType': conduta, 'hospital': hospital}),
        );
        if (response.statusCode >= 200 && response.statusCode < 300) {
          return;
        } else {
          throw Exception(
            'Erro ao atualizar conduta e hospital: ${response.statusCode} - ${response.body}',
          );
        }
      } catch (e) {
        throw Exception('Erro ao realizar atualização de conduta e hospital: $e');
      }
    }

    Future<void> cancelarEmergencia({
        required String id,
        String? gravidade,
        required String motivo,
        required String descricao,
    }) async {
        final url = Uri.parse(
            '${ApiConfig.baseUrl}/occurrence/$id/cancelamento-mr',
        );

        final token = await SecureStorage.getToken();

        final response = await http.put(
            url,
            headers: {
                'Content-Type': 'application/json',
                if (token != null && token.isNotEmpty)
                    'Authorization': 'Bearer $token',
            },
            body: jsonEncode({
                'gravidade': gravidade,
                'motivo': motivo,
                'descricao': descricao,
            }),
        );

        if (response.statusCode < 200 || response.statusCode >= 300) {
            throw Exception(
                'Erro ao cancelar emergência (${response.statusCode}): '
                '${utf8.decode(response.bodyBytes)}',
            );
        }
    }
}