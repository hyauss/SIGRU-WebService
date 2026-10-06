import 'MedicoReguladorEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Models/HistoricoEmergenciaModel.dart';

class MedicoReguladorEmergencieService {
  // Emergências Ativas
  Future<List<MedicoReguladorEmergenciaModel>> fetchEmergenciasAtivas() async {
    await Future.delayed(const Duration(milliseconds: 300));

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

  // Histórico de Emergências (Mock do Service)
  Future<List<HistoricoEmergenciaModel>> fetchHistorico() async {
    await Future.delayed(const Duration(milliseconds: 300));

    return [
      HistoricoEmergenciaModel(
        id: '1',
        numero: '12345678911',
        apelido: '(RT1) Afogamento',
        tipoLigacao: 'ATENDIMENTO',
        encerradoEm: '20:20:20 01/01/2026',
        motivo: 'Desistência',
      ),
      HistoricoEmergenciaModel(
        id: '2',
        numero: '12345678910',
        apelido: 'Desistência: (RT1) Afogamento',
        tipoLigacao: 'DESISTÊNCIA',
        encerradoEm: '20:20:20 01/01/2026',
        motivo: 'Finalizado',
      ),
      HistoricoEmergenciaModel(
        id: '3',
        numero: '12345678917',
        apelido: 'Trote',
        tipoLigacao: 'TROTE',
        encerradoEm: '20:20:20 01/01/2026',
        motivo: 'Finalizado',
      ),
      HistoricoEmergenciaModel(
        id: '4',
        numero: '12345678912',
        apelido: '(RC7) Convulsão',
        tipoLigacao: 'ATENDIMENTO',
        encerradoEm: '20:20:20 31/12/2025',
        motivo: 'MR orientou',
      ),
    ];
  }
}