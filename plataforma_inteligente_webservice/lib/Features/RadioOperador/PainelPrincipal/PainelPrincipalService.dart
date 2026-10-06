import 'Models/PainelEmergencyModel.dart';
import 'Models/PainelResourceModel.dart';
import '../AmbulanciaService.dart';

class PainelPrincipalService {
  final AmbulanciaService _ambulanciaService;

  PainelPrincipalService({AmbulanciaService? ambulanciaService})
    : _ambulanciaService = ambulanciaService ?? AmbulanciaService();

  Future<List<PainelEmergencyModel>> fetchUnassignedEmergencies() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return const [
      PainelEmergencyModel(
        numero: '12345678913',
        gravidade: 'R02',
        apelido: '[R02] Gestante em trabalho de parto',
        municipio: 'Santo André',
        bairro: 'Centro',
        recurso: 'USA-01',
        recursoSolicitado: 'Unidade de Suporte Avançado',
        logradouro: 'Exemplo',
        numeroEndereco: '1600',
        pontoReferenciaLocal:
            'Exemplo exemplo exemplo exemplo exemplo exemplo exemplo exemplo exemplo',
        avenidaProximaConhecida: 'Avenida Exemplo',
        pontoReferenciaAvenida:
            'Exemplo exemplo exemplo exemplo exemplo exemplo exemplo exemplo exemplo',
        hasSolicitacaoBrevidade: true,
      ),
      PainelEmergencyModel(
        numero: '12345678914',
        gravidade: 'R73',
        apelido: '[R73] Desastre ou IMV',
        municipio: 'São Paulo',
        bairro: 'Moema',
        recurso: 'USB-02',
        recursoSolicitado: 'Unidade de Suporte Básico',
        logradouro: 'Avenida Ibirapuera',
        numeroEndereco: '1000',
        pontoReferenciaLocal: 'Próximo ao parque',
        avenidaProximaConhecida: 'Avenida dos Bandeirantes',
        pontoReferenciaAvenida: 'Entrada principal',
      ),
      PainelEmergencyModel(
        numero: '12345678915',
        gravidade: 'R20',
        apelido: '[R20] Mal súbito no adulto',
        municipio: 'São Paulo',
        bairro: 'Vila Andrade',
        recurso: 'UIR-03',
        recursoSolicitado: 'Unidade de Intervenção Rápida',
        logradouro: 'Rua da Vila',
        numeroEndereco: '250',
        pontoReferenciaLocal: 'Próximo à praça',
        avenidaProximaConhecida: 'Avenida Giovanni Gronchi',
        pontoReferenciaAvenida: 'Acesso pela entrada lateral',
        hasSolicitacaoBrevidade: true,
      ),
      PainelEmergencyModel(
        numero: '12345678916',
        gravidade: 'R24',
        apelido: '[R24] Problemas em extremidades',
        municipio: 'Votuporanga',
        bairro: 'Centro',
        recurso: 'UIR-04',
        recursoSolicitado: 'Unidade de Intervenção Rápida',
        logradouro: 'Rua Amazonas',
        numeroEndereco: '125',
        pontoReferenciaLocal: 'Próximo à prefeitura',
        avenidaProximaConhecida: 'Avenida Vale do Sol',
        pontoReferenciaAvenida: 'Em frente ao terminal',
      ),
      PainelEmergencyModel(
        numero: '12345678917',
        gravidade: 'R11',
        apelido: '[R11] Ferimentos em extremidades',
        municipio: 'Itapecerica',
        bairro: 'Jardim Jacira',
        recurso: 'UIR-05',
        recursoSolicitado: 'Unidade de Intervenção Rápida',
        logradouro: 'Rua das Flores',
        numeroEndereco: '80',
        pontoReferenciaLocal: 'Próximo à escola municipal',
        avenidaProximaConhecida: 'Estrada do Jacira',
        pontoReferenciaAvenida: 'Acesso pelo portão azul',
      ),
      PainelEmergencyModel(
        numero: '12345678918',
        gravidade: 'R07',
        apelido: '[R07] Hemorragia',
        municipio: 'Santo André',
        bairro: 'Jardim do Estádio',
        recurso: 'UIR-06',
        recursoSolicitado: 'Unidade de Intervenção Rápida',
        logradouro: 'Rua do Estádio',
        numeroEndereco: '45',
        pontoReferenciaLocal: 'Próximo ao campo',
        avenidaProximaConhecida: 'Avenida Capitão Mário Toledo',
        pontoReferenciaAvenida: 'Entrada pela rua lateral',
      ),
    ];
  }

  Future<List<PainelEmergencyModel>> fetchAssignedEmergencies() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return const [
      PainelEmergencyModel(
        numero: '12345678919',
        gravidade: 'R02',
        apelido: '[R02] Gestante em trabalho de parto',
        municipio: 'Santo André',
        bairro: 'Centro',
        recurso: 'AMB-9070',
        recursoSolicitado: 'Unidade de Suporte Avançado',
        logradouro: 'Exemplo',
        numeroEndereco: '1600',
        pontoReferenciaLocal:
            'Exemplo exemplo exemplo exemplo exemplo exemplo exemplo exemplo exemplo',
        avenidaProximaConhecida: 'Avenida Exemplo',
        pontoReferenciaAvenida:
            'Exemplo exemplo exemplo exemplo exemplo exemplo exemplo exemplo exemplo',
        status: 'Aguardando vaga no hospital',
        hospitalUpa: 'Hospital Exemplo - Rua Exemplo, Número 100, Bairro Exemplo',
        hasSolicitacaoBrevidade: true,
      ),
      PainelEmergencyModel(
        numero: '12345678920',
        gravidade: 'R73',
        apelido: '[R73] Desastre ou IMV',
        municipio: 'São Paulo',
        bairro: 'Moema',
        recurso: 'AMB-9072',
        recursoSolicitado: 'Unidade de Suporte Básico',
        logradouro: 'Avenida Ibirapuera',
        numeroEndereco: '1000',
        pontoReferenciaLocal: 'Próximo ao parque',
        avenidaProximaConhecida: 'Avenida dos Bandeirantes',
        pontoReferenciaAvenida: 'Entrada principal',
        status: 'Deslocando-se para o local',
        hospitalUpa: 'Hospital Municipal de São Paulo',
      ),
      PainelEmergencyModel(
        numero: '12345678921',
        gravidade: 'R20',
        apelido: '[R20] Mal súbito no adulto',
        municipio: 'São Paulo',
        bairro: 'Vila Andrade',
        recurso: 'AMB-9083',
        recursoSolicitado: 'Unidade de Suporte Básico',
        logradouro: 'Rua da Vila',
        numeroEndereco: '250',
        pontoReferenciaLocal: 'Próximo à praça',
        avenidaProximaConhecida: 'Avenida Giovanni Gronchi',
        pontoReferenciaAvenida: 'Acesso pela entrada lateral',
        status: 'Em atendimento',
        hospitalUpa: 'UPA Vila Andrade',
      ),
      PainelEmergencyModel(
        numero: '12345678922',
        gravidade: 'R24',
        apelido: '[R24] Problemas em extremidades',
        municipio: 'Votuporanga',
        bairro: 'Centro',
        recurso: 'AMB-9081',
        recursoSolicitado: 'Unidade de Suporte Básico',
        logradouro: 'Rua Amazonas',
        numeroEndereco: '125',
        pontoReferenciaLocal: 'Próximo à prefeitura',
        avenidaProximaConhecida: 'Avenida Vale do Sol',
        pontoReferenciaAvenida: 'Em frente ao terminal',
        status: 'Aguardando orientação',
        hospitalUpa: 'Santa Casa de Votuporanga',
      ),
      PainelEmergencyModel(
        numero: '12345678923',
        gravidade: 'R11',
        apelido: '[R11] Ferimentos em extremidades',
        municipio: 'Itapecerica',
        bairro: 'Jardim Jacira',
        recurso: 'AMB-9082',
        recursoSolicitado: 'Unidade de Suporte Básico',
        logradouro: 'Rua das Flores',
        numeroEndereco: '80',
        pontoReferenciaLocal: 'Próximo à escola municipal',
        avenidaProximaConhecida: 'Estrada do Jacira',
        pontoReferenciaAvenida: 'Acesso pelo portão azul',
        status: 'Em deslocamento até o hospital',
        hospitalUpa: 'Hospital Geral de Itapecerica da Serra',
      ),
    ];
  }

  Future<List<PainelResourceModel>> fetchResources() async {
    return _ambulanciaService.buscarAmbulancias();
  }

  Future<PainelEmergencyModel> assignEmergency(
    PainelEmergencyModel emergency,
    PainelResourceModel resource,
  ) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return emergency.copyWith(
      recurso: resource.nome,
      status: 'Aguardando despacho',
    );
  }
}
