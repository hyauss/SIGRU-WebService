import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';

class SelectedEmergencyService {
  Future<NovaEmergenciaModel> getEmergencyById(
    String id,
  ) async {
    // final url = Uri.parse('${ApiConfig.baseUrl}/auth/loginCRU');

    // try {
    //   final response = await http.post(
    //     url,
    //     headers: {
    //       'Content-Type': 'application/json',
    //     },
    //     body: jsonEncode({'senha': senha, 'email': email}),
    //   );

    //   if (response.statusCode == 200) {
    //     return NovaEmergenciaModel.fromJson(jsonDecode(response.body));
    //   } else {
    //     throw Exception('Erro ao buscar emergência: ${response.statusCode}');
    //   }
    // } catch (e) {
    //   throw Exception('Erro ao buscar emergência: $e');
    // }

    //mock
    return NovaEmergenciaModel(
      id: id,
      numeroEmergencia: "0001131",
      nomeSolicitante: 'Maria da Silva',
      telefoneSolicitante: '(31) 99999-9999',
      tipoLigacao: TipoLigacao.atendimento,
      municipio: 'Belo Horizonte',
      bairro: 'Centro',
      logradouro: 'Rua Principal',
      numeroEndereco: '100',
      avenidaProximaConhecida: 'Avenida Central',
      pontoReferenciaAvenida: 'Próximo à praça',
      pontoReferenciaLocal: 'Em frente ao número 100',
      descricaoOcorrencia: 'Paciente com mal-estar súbito.',
      forteValenciaSocial: false,
      etiologiaPotencialmenteGrave: false,
      semiologiaPotencialmenteGrave: true,
      apelido: Apelidos.rc1,
      falaDoPaciente: 'Sim',
      consegueFalar: 'Sim',
      mexeOsBracos: 'Sim',
      mexeAsPernas: 'Sim',
      estaSangrando: 'Não',
      respiracaoPaciente: 'Normal',
      estaComFaltaDeAr: 'Não',
      corPeleNormal: 'Sim',
      peleQuenteOuFria: 'Quente',
      queixasAdicionais: 'Sem outras queixas.',
      registradaEm: DateTime.now(),
    );
  }
}