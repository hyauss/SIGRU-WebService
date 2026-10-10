import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyService.dart';

class RegularEmergenciaMrService {
  final SelectedEmergencyService _selectedEmergencyService = SelectedEmergencyService();

  Future<NovaEmergenciaModel> buscarEmergencia(String id) {
    return _selectedEmergencyService.getEmergencyById(id);
  }
}