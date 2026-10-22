import 'package:flutter/foundation.dart';
import 'Models/PainelEmergencyModel.dart';
import 'Models/PainelResourceModel.dart';
import 'PainelPrincipalService.dart';

class PainelPrincipalViewModel extends ChangeNotifier {
  final PainelPrincipalService _service;

  PainelPrincipalViewModel(this._service);

  static const String statusAguardandoConfirmacao = 'Aguardando confirmação da ambulância';

  List<PainelEmergencyModel> _unassignedEmergencies = [];
  List<PainelEmergencyModel> _assignedEmergencies = [];
  List<PainelResourceModel> _resources = [];
  bool _isLoading = false;
  String? _error;

  List<PainelEmergencyModel> get unassignedEmergencies =>
      _unassignedEmergencies;
  List<PainelEmergencyModel> get assignedEmergencies => _assignedEmergencies;
  List<PainelResourceModel> get resources => _resources;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadPanel() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _service.fetchUnassignedEmergencies(),
        _service.fetchAssignedEmergencies(),
        _service.fetchResources(),
      ]);
      _unassignedEmergencies = results[0] as List<PainelEmergencyModel>;
      _assignedEmergencies = results[1] as List<PainelEmergencyModel>;
      _resources = results[2] as List<PainelResourceModel>;
    } catch (exception) {
      _error = 'Não foi possível carregar o painel: $exception';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> assignEmergency(
    PainelEmergencyModel emergency,
    PainelResourceModel selectedResource,
  ) async {
    final resourceIndex = _resources.indexWhere(
      (resource) =>
          resource.nome == selectedResource.nome &&
          resource.status == 'Disponível',
    );
    if (resourceIndex == -1) {
      _error = 'Não há recursos disponíveis para empenhar esta emergência.';
      notifyListeners();
      return null;
    }

    final resource = _resources[resourceIndex];
    try {
      final assignedEmergency = await _service.assignEmergency(
        emergency,
        resource,
      );
      _unassignedEmergencies =
          _unassignedEmergencies
              .where((item) => item.numero != emergency.numero)
              .toList();
      _assignedEmergencies = [assignedEmergency, ..._assignedEmergencies];
      _resources = List.from(_resources)
        ..[resourceIndex] = resource.copyWith(
          status: statusAguardandoConfirmacao,
        );
      _error = null;
      notifyListeners();
      return resource.nome;
    } catch (exception) {
      _error = 'Não foi possível empenhar a emergência: $exception';
      notifyListeners();
      return null;
    }
  }

  Future<bool> releaseAmbulance(PainelEmergencyModel emergency) async {
    try {
      await _service.releaseAmbulance(emergency.idParaDetalhes);
    } catch (e) {
      _error = 'Não foi possível liberar a ambulância: $e';
      notifyListeners();
      return false;
    }

    await loadPanel();
    return true;
  }
}
