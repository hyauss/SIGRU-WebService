import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../DesingSystem/Core/ApiConfig.dart';
import '../../../DesingSystem/Core/SecureStorage.dart';
import '../../NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import '../../NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import '../PainelPrincipal/Models/PainelEmergencyModel.dart';

class EmpenharService {
  Future<NovaEmergenciaModel> getEmergencyDetails(
    PainelEmergencyModel emergency,
  ) async {
    final id = emergency.idParaDetalhes;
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
      }
    } catch (_) {
      // Ignora erro de rede/parsing e segue para o fallback com dados já presentes no card
    }

    final apelidoNormalizado = emergency.apelido.toLowerCase();
    final apelido = switch (apelidoNormalizado) {
      final value when value.contains('alerg') => Apelidos.rc2,
      final value when value.contains('desastre') ||
          value.contains('imv') =>
        Apelidos.rt3,
      final value when value.contains('gestante') => Apelidos.ro2,
      final value when value.contains('mal súbito') => Apelidos.rc20,
      final value when value.contains('hemorragia') => Apelidos.rc18,
      final value when value.contains('extremidades') => Apelidos.rc24,
      _ => Apelidos.rc1,
    };

    return NovaEmergenciaModel(
      id: emergency.idParaDetalhes,
      numeroEmergencia: emergency.numero,
      telefoneSolicitante: '',
      tipoLigacao: TipoLigacao.atendimento,
      municipio: emergency.municipio,
      bairro: emergency.bairro,
      logradouro: emergency.logradouro,
      pontoReferenciaLocal: emergency.pontoReferenciaLocal,
      descricaoOcorrencia: emergency.apelido,
      gravidade: emergency.gravidade,
      apelido: apelido,
    );
  }
}
