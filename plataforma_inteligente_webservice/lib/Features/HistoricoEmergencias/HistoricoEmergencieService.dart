import '../../DesingSystem/Models/HistoricoEmergenciaModel.dart';

class HistoricoEmergencieService {
  /// Busca o histórico de emergências encerradas (Simulando resposta da API)
  Future<List<HistoricoEmergenciaModel>> fetchHistorico({bool forceEmpty = false}) async {
    // Simula tempo de resposta do servidor (1 segundo)
    await Future.delayed(const Duration(seconds: 1));

    if (forceEmpty) return [];

    return [
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678911',
        apelido: '(RT1) Afogamento',
        tipoLigacao: 'ATENDIMENTO',
        encerradoEm: '20:20:20 01/01/2026',
        motivo: 'Desistência',
      ),
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678910',
        apelido: 'Desistência: (RT1) Afogamento ',
        tipoLigacao: 'DESISTÊNCIA',
        encerradoEm: '20:20:20 01/01/2026',
        motivo: 'Finalizado',
      ),
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678917',
        apelido: 'Trote',
        tipoLigacao: 'TROTE',
        encerradoEm: '20:20:20 01/01/2026',
        motivo: 'Finalizado',
      ),
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678912',
        apelido: '(RC7) Convulsão',
        tipoLigacao: 'ATENDIMENTO',
        encerradoEm: '20:20:20 31/12/2025',
        motivo: 'MR orientou',
      ),
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678913',
        apelido: 'Cobrança: (RC7) Convulsão ',
        tipoLigacao: 'COBRANÇA',
        encerradoEm: '20:20:20 01/01/2026',
        motivo: 'Finalizado',
      ),
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678914',
        apelido: 'Cancelada',
        tipoLigacao: 'NÃO DEFINIDO',
        encerradoEm: '20:20:20 31/12/2025',
        motivo: 'Cancelado',
      ),
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678915',
        apelido: 'Engano',
        tipoLigacao: 'ENGANO',
        encerradoEm: '20:20:20 31/12/2025',
        motivo: 'Finalizado',
      ),
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678915',
        apelido: 'Informações',
        tipoLigacao: 'INFORMAÇÕES',
        encerradoEm: '20:20:20 31/12/2025',
        motivo: 'Finalizado',
      ),
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678915',
        apelido: 'Orientação',
        tipoLigacao: 'ORIENTAÇÃO',
        encerradoEm: '20:20:20 31/12/2025',
        motivo: 'Finalizado',
      ),
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678916',
        apelido: '(RT4) Ferimentos perfuro-penetrantes',
        tipoLigacao: 'ATENDIMENTO',
        encerradoEm: '20:20:20 31/12/2025',
        motivo: 'Atendimento realizado',
      ),
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678916',
        apelido: '(RT4) Ferimentos perfuro-penetrantes',
        tipoLigacao: 'ATENDIMENTO',
        encerradoEm: '20:20:20 31/12/2025',
        motivo: 'Atendido por terceiros',
      ),
      HistoricoEmergenciaModel(
        id: '12345678911',
        numero: '12345678916',
        apelido: '(RC24) Problemas em extremidades',
        tipoLigacao: 'ATENDIMENTO',
        encerradoEm: '20:20:20 31/12/2025',
        motivo: 'Outro órgão acionado',
      ),
    ];
  }
}