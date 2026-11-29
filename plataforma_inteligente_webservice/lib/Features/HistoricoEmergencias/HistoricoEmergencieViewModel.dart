import 'package:flutter/material.dart';
import '../../DesingSystem/Models/HistoricoEmergenciaModel.dart';
import 'HistoricoEmergencieService.dart';

class HistoricoEmergencieViewModel extends ChangeNotifier {
  final HistoricoEmergencieService _service;

  HistoricoEmergencieViewModel(this._service);

  // Estados internos do histórico
  List<HistoricoEmergenciaModel> _allHistorico = [];
  List<HistoricoEmergenciaModel> _filteredHistorico = [];
  bool _isLoading = false;
  String _searchQuery = '';

  // Getters para a View
  List<HistoricoEmergenciaModel> get historico => _filteredHistorico;
  bool get isLoading => _isLoading;
  bool get isEmpty => _filteredHistorico.isEmpty && !_isLoading;

  /// Carrega a lista de histórico chamando o serviço
  Future<void> loadHistorico({bool forceEmpty = false}) async {
    _isLoading = true;
    notifyListeners();

    _allHistorico = await _service.fetchHistorico(forceEmpty: forceEmpty);
    _filterHistorico();

    _isLoading = false;
    notifyListeners();
  }

  /// Filtra os registros do histórico conforme o texto digitado
  void filterSearch(String query) {
    _searchQuery = query;
    _filterHistorico();
    notifyListeners();
  }

  void _filterHistorico() {
    if (_searchQuery.isEmpty) {
      _filteredHistorico = List.from(_allHistorico);
    } else {
      _filteredHistorico = _allHistorico.where((item) {
        return item.numero.contains(_searchQuery) ||
            item.apelido.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            item.tipoLigacao.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            item.motivo.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }
  }
}