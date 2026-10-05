import '../NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import '../NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import '../PainelPrincipal/Models/PainelEmergencyModel.dart';

class EmpenharService {
  Future<NovaEmergenciaModel> getEmergencyDetails(
    PainelEmergencyModel emergency,
  ) async {
    final nickname = emergency.nickname.toLowerCase();
    final apelido = switch (nickname) {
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
      id: emergency.detailsId,
      numeroEmergencia: emergency.number,
      telefoneSolicitante: '',
      tipoLigacao: TipoLigacao.atendimento,
      municipio: emergency.city,
      bairro: emergency.neighborhood,
      logradouro: '',
      pontoReferenciaLocal: '',
      descricaoOcorrencia: emergency.nickname,
      gravidade: emergency.severity,
      apelido: apelido,
    );
  }
}
