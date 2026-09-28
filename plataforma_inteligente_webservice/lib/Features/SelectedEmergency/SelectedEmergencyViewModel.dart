import 'package:flutter/material.dart';
import 'SelectedEmergencyService.dart';

class SelectedEmergencyViewModel extends ChangeNotifier {
  final SelectedEmergencyService service;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  SelectedEmergencyViewModel(this.service);

  void loadEmergencyDetails(String id) {
    _isLoading = true;
    notifyListeners();

    // Lógica para carregar detalhes da emergência
    _isLoading = false;
    notifyListeners();
  }
}
