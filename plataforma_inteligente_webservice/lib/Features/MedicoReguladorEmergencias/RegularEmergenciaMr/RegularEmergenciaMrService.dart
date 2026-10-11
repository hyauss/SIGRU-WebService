import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/ApiConfig.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/SecureStorage.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyService.dart';

class RegularEmergenciaMrService {
    final SelectedEmergencyService _selectedEmergencyService =
        SelectedEmergencyService();

    Future<NovaEmergenciaModel> buscarEmergencia(String id) {
        return _selectedEmergencyService.getEmergencyById(id);
    }

    Future<void> regularEmergencia({
        required String id,
        required String gravidade,
        required String tipoAmbulancia,
    }) async {
        final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/$id/regulacao');
        final token = await SecureStorage.getToken();

        final headers = {
            'Content-Type': 'application/json',
            if (token != null && token.isNotEmpty)
                'Authorization': 'Bearer $token',
        };

        final response = await http.put(
            url,
            headers: headers,
            body: jsonEncode({
                'classificacaoRisco': gravidade.toUpperCase(),
                'precisaAmbulancia': true,
                'tipoAmbulancia': tipoAmbulancia,
            }),
        );

        if (response.statusCode < 200 || response.statusCode >= 300) {
            throw Exception(
                'Erro ao regular emergência (${response.statusCode}): '
                '${utf8.decode(response.bodyBytes)}',
            );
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