import 'Models/PainelEmergencyModel.dart';
import 'Models/PainelResourceModel.dart';

class PainelPrincipalService {
  Future<List<PainelEmergencyModel>> fetchUnassignedEmergencies() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return const [
      PainelEmergencyModel(
        number: '12345678913',
        severity: 'R02',
        nickname: '[R02] Gestante em trabalho de parto',
        city: 'Santo André',
        neighborhood: 'Centro',
        resource: 'USA-01',
        hasBrevityRequest: true,
      ),
      PainelEmergencyModel(
        number: '12345678914',
        severity: 'R73',
        nickname: '[R73] Desastre ou IMV',
        city: 'São Paulo',
        neighborhood: 'Moema',
        resource: 'USB-02',
      ),
      PainelEmergencyModel(
        number: '12345678915',
        severity: 'R20',
        nickname: '[R20] Mal súbito no adulto',
        city: 'São Paulo',
        neighborhood: 'Vila Andrade',
        resource: 'UIR-03',
        hasBrevityRequest: true,
      ),
      PainelEmergencyModel(
        number: '12345678916',
        severity: 'R24',
        nickname: '[R24] Problemas em extremidades',
        city: 'Votuporanga',
        neighborhood: 'Centro',
        resource: 'UIR-04',
      ),
      PainelEmergencyModel(
        number: '12345678917',
        severity: 'R11',
        nickname: '[R11] Ferimentos em extremidades',
        city: 'Itapecerica',
        neighborhood: 'Jardim Jacira',
        resource: 'UIR-05',
      ),
      PainelEmergencyModel(
        number: '12345678918',
        severity: 'R07',
        nickname: '[R07] Hemorragia',
        city: 'Santo André',
        neighborhood: 'Jardim do Estádio',
        resource: 'UIR-06',
      ),
    ];
  }

  Future<List<PainelEmergencyModel>> fetchAssignedEmergencies() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return const [
      PainelEmergencyModel(
        number: '12345678919',
        severity: 'R02',
        nickname: '[R02] Gestante em trabalho de parto',
        city: 'Santo André',
        neighborhood: 'Centro',
        resource: 'AMB-9070',
        status: 'Aguardando vaga no hospital',
        hasBrevityRequest: true,
      ),
      PainelEmergencyModel(
        number: '12345678920',
        severity: 'R73',
        nickname: '[R73] Desastre ou IMV',
        city: 'São Paulo',
        neighborhood: 'Moema',
        resource: 'AMB-9072',
        status: 'Deslocando-se para o local',
      ),
      PainelEmergencyModel(
        number: '12345678921',
        severity: 'R20',
        nickname: '[R20] Mal súbito no adulto',
        city: 'São Paulo',
        neighborhood: 'Vila Andrade',
        resource: 'AMB-9083',
        status: 'Em atendimento',
      ),
      PainelEmergencyModel(
        number: '12345678922',
        severity: 'R24',
        nickname: '[R24] Problemas em extremidades',
        city: 'Votuporanga',
        neighborhood: 'Centro',
        resource: 'AMB-9081',
        status: 'Aguardando orientação',
      ),
      PainelEmergencyModel(
        number: '12345678923',
        severity: 'R11',
        nickname: '[R11] Ferimentos em extremidades',
        city: 'Itapecerica',
        neighborhood: 'Jardim Jacira',
        resource: 'AMB-9082',
        status: 'Em deslocamento até o hospital',
      ),
    ];
  }

  Future<List<PainelResourceModel>> fetchResources() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return const [
      PainelResourceModel(
        name: 'AMB-9070',
        status: 'Disponível',
        location: 'Santo André',
      ),
      PainelResourceModel(
        name: 'AMB-9072',
        status: 'Disponível',
        location: 'São Paulo',
      ),
      PainelResourceModel(
        name: 'AMB-9083',
        status: 'Em atendimento',
        location: 'São Paulo',
      ),
      PainelResourceModel(
        name: 'AMB-9081',
        status: 'Disponível',
        location: 'Votuporanga',
      ),
      PainelResourceModel(
        name: 'AMB-9082',
        status: 'Em deslocamento',
        location: 'Itapecerica',
      ),
      PainelResourceModel(
        name: 'AMB-9085',
        status: 'Disponível',
        location: 'Santo André',
      ),
    ];
  }

  Future<PainelEmergencyModel> assignEmergency(
    PainelEmergencyModel emergency,
    PainelResourceModel resource,
  ) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return emergency.copyWith(
      resource: resource.name,
      status: 'Aguardando despacho',
    );
  }
}
