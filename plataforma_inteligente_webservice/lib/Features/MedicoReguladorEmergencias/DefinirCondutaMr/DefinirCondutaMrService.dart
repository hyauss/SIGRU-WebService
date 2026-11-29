import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/ApiConfig.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/SecureStorage.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyService.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/Models/HospitalModel.dart';

class DefinirCondutaMrService {
    final SelectedEmergencyService _selectedEmergencyService =
        SelectedEmergencyService();

    Future<NovaEmergenciaModel> buscarEmergencia(String id) {
        return _selectedEmergencyService.getEmergencyById(id);
    }

    Future<void> definirConduta({
        required String conduta,
        String? hospital,
        required String id,
        List<String> pacientesParaTransporte = const [],
    }) async {
        final url = Uri.parse('${ApiConfig.baseUrl}/occurrence/conduta/$id');

        final token = await SecureStorage.getToken();

        try {
            final response = await http.put(
                url,
                headers: {
                    'Content-Type': 'application/json',
                    if (token != null && token.isNotEmpty)
                        'Authorization': 'Bearer $token',
                },
                body: jsonEncode({
                    'conclusionType': conduta,
                    if (hospital != null) 'hospital': hospital,
                    'pacientesParaTransporte': pacientesParaTransporte,
                }),
            );

            if (response.statusCode >= 200 && response.statusCode < 300) {
                return;
            }

            throw Exception(
                'Erro ao definir conduta: ${response.statusCode} - '
                '${utf8.decode(response.bodyBytes)}',
            );
        } catch (e) {
            throw Exception('Erro ao realizar definição de conduta: $e');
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

    Future<List<HospitalModel>> buscarHospitais() async {
        final url = Uri.parse('${ApiConfig.baseUrl}/hospitais');
        final token = await SecureStorage.getToken();

        final response = await http.get(
            url,
            headers: {
                'Content-Type': 'application/json',
                if (token != null && token.isNotEmpty)
                    'Authorization': 'Bearer $token',
            },
        );

        if (response.statusCode >= 200 && response.statusCode < 300) {
            final List<dynamic> dados = jsonDecode(utf8.decode(response.bodyBytes));

            return dados
                .map((json) => HospitalModel.fromJson(json as Map<String, dynamic>))
                .toList();
        }

        throw Exception(
            'Erro ao buscar hospitais (${response.statusCode}): '
            '${utf8.decode(response.bodyBytes)}',
        );
    }
}