import 'MedicoReguladorEmergenciaModel.dart';

class MedicoReguladorEmergencieService {
  Future<List<MedicoReguladorEmergenciaModel>> fetchEmergenciasAtivas() async {
    // Simula tempo de resposta do servidor
    await Future.delayed(const Duration(milliseconds: 600));

    return [
      MedicoReguladorEmergenciaModel(
        numero: '12345678913',
        apelido: '(RG2) Gestante em trabalho de parto',
        tipoLigacao: 'ATENDIMENTO',
        status: 'Com o MR',
        acaoTipo: TipoAcaoMR.regular,
      ),
      MedicoReguladorEmergenciaModel(
        numero: '12345678914',
        apelido: '(RT3) Desastre ou IMV',
        tipoLigacao: 'AMV / IMV',
        status: 'Aguardando empenho',
        hasCobrancaAlerta: true,
        acaoTipo: TipoAcaoMR.finalizar,
      ),
      MedicoReguladorEmergenciaModel(
        numero: '12345678915',
        apelido: '(RC20) Mal súbito no adulto',
        tipoLigacao: 'ATENDIMENTO',
        status: 'Aguardando empenho',
        acaoTipo: TipoAcaoMR.definirConduta,
      ),
      MedicoReguladorEmergenciaModel(
        numero: '12345678916',
        apelido: '(RC24) Problemas em extremidades',
        tipoLigacao: 'ATENDIMENTO',
        status: 'Em atendimento',
        acaoTipo: TipoAcaoMR.riscoRelatado,
      ),
    ];
  }
}