import 'package:flutter/material.dart';
import '../../DesingSystem/Models/EmergenciaModel.dart';
import 'ActiveEmergencieService.dart';

class ActiveEmergencieViewModel extends ChangeNotifier {
  final ActiveEmergencieService _service;

  ActiveEmergencieViewModel(this._service);

  // Estados internos da tela
  List<EmergenciaModel> _allEmergencias = [];
  List<EmergenciaModel> _filteredEmergencias = [];
  bool _isLoading = false;
  String _searchQuery = '';

  // Getters para a View ler as informações de forma segura
  List<EmergenciaModel> get emergencias => _filteredEmergencias;
  bool get isLoading => _isLoading;
  bool get isEmpty => _filteredEmergencias.isEmpty && !_isLoading;

  /// Carrega a lista chamando o Service
  Future<void> loadEmergencias({bool forceEmpty = false}) async {
    _isLoading = true;
    notifyListeners(); // Avisa a View para mostrar o indicador de carregamento

    _allEmergencias = await _service.fetchEmergencias(forceEmpty: forceEmpty);
    _filterEmergencias();

    _isLoading = false;
    notifyListeners(); // Avisa a View que os dados chegaram!
  }

  /// Filtra a lista de chamados conforme o usuário digita na busca
  void filterSearch(String query) {
    _searchQuery = query;
    _filterEmergencias();
    notifyListeners();
  }

  void _filterEmergencias() {
    if (_searchQuery.isEmpty) {
      _filteredEmergencias = List.from(_allEmergencias);
    } else {
      _filteredEmergencias = _allEmergencias.where((e) {
        return e.numero.contains(_searchQuery) ||
            e.apelido.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            e.status.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }
  }
}