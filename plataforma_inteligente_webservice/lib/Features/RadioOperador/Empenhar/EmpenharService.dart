import '../../NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import '../../NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import '../PainelPrincipal/Models/PainelEmergencyModel.dart';

class EmpenharService {
  Future<NovaEmergenciaModel> getEmergencyDetails(
    PainelEmergencyModel emergency,
  ) async {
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
      logradouro: '',
      pontoReferenciaLocal: '',
      descricaoOcorrencia: emergency.apelido,
      gravidade: emergency.gravidade,
      apelido: apelido,
    );
  }
}
