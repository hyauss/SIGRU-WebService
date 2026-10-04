import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyService.dart';

class SelectedEmergencyViewModel extends ChangeNotifier {
  final SelectedEmergencyService selectedEmergencyService;
  bool isLoading = false;
  String? error;
  NovaEmergenciaModel? occurrence;

  SelectedEmergencyViewModel(this.selectedEmergencyService,);

  Future<void> getEmergencyById(id) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final response = await selectedEmergencyService.getEmergencyById(id);
      occurrence = response;
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

    String loadingValue<T>(
    T? value,
    String Function(T value) formatter,
  ) {
    return value == null ? 'Carregando...' : formatter(value);
  }
}
