import 'package:flutter/material.dart';
import 'MedicoReguladorEmergenciaModel.dart';
import 'MedicoReguladorEmergencieService.dart';

class MedicoReguladorEmergencieViewModel extends ChangeNotifier {
  final MedicoReguladorEmergencieService service;

  List<MedicoReguladorEmergenciaModel> _allEmergencias = [];
  List<MedicoReguladorEmergenciaModel> _filteredEmergencias = [];
  bool _isLoading = false;

  MedicoReguladorEmergencieViewModel(this.service);

  List<MedicoReguladorEmergenciaModel> get emergencias => _filteredEmergencias;
  bool get isLoading => _isLoading;
  bool get isEmpty => !_isLoading && _filteredEmergencias.isEmpty;

  Future<void> loadEmergencias() async {
    _isLoading = true;
    notifyListeners();

    try {
      _allEmergencias = await service.fetchEmergenciasAtivas();
      _filteredEmergencias = List.from(_allEmergencias);
    } catch (e) {
      _allEmergencias = [];
      _filteredEmergencias = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void filterSearch(String query) {
    if (query.isEmpty) {
      _filteredEmergencias = List.from(_allEmergencias);
    } else {
      _filteredEmergencias = _allEmergencias.where((item) {
        final q = query.toLowerCase();
        return item.numero.toLowerCase().contains(q) ||
            item.apelido.toLowerCase().contains(q) ||
            item.status.toLowerCase().contains(q);
      }).toList();
    }
    notifyListeners();
  }
}