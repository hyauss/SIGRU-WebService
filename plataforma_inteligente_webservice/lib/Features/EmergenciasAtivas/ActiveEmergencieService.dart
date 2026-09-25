import '../../DesingSystem/Models/EmergenciaModel.dart';

class ActiveEmergencieService {
  /// Busca a lista de emergências (Simulando uma chamada de API do backend)
  Future<List<EmergenciaModel>> fetchEmergencias({bool forceEmpty = false}) async {
    // Simula 1 segundo de espera de rede do servidor
    await Future.delayed(const Duration(seconds: 1));

    // Se a flag forceEmpty for verdadeira, retorna uma lista vazia
    if (forceEmpty) return [];

    // Retorna os dados simulados exatamente iguais ao seu Figma
    return [
      EmergenciaModel(
        id: "1231231",
        numero: '12345678913',
        apelido: '[R02] Gestante em trabalho de parto',
        tipoLigacao: 'ATENDIMENTO',
        status: 'Com o TARM',
      ),
      EmergenciaModel(
        id: "1231231",
        numero: '12345678914',
        apelido: '[R73] Desastre ou IMV',
        tipoLigacao: 'AMV / IMV',
        status: 'Aguardando empenho',
      ),
      EmergenciaModel(
        id: "1231231",
        numero: '12345678915',
        apelido: '[R20] Mal subito no adulto',
        tipoLigacao: 'ATENDIMENTO',
        status: 'Aguardando empenho',
      ),
      EmergenciaModel(
        id: "1231231",
        numero: '12345678916',
        apelido: '[R24] Problemas em extremidades',
        tipoLigacao: 'ATENDIMENTO',
        status: 'Em atendimento',
      ),
    ];
  }
}