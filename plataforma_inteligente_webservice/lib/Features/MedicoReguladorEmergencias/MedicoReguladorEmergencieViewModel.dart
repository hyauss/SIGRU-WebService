import 'package:flutter/material.dart';
import 'MedicoReguladorEmergenciaModel.dart';
import 'MedicoReguladorEmergencieService.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Models/HistoricoEmergenciaModel.dart';

class MedicoReguladorEmergencieViewModel extends ChangeNotifier {
  final MedicoReguladorEmergencieService _service;

  List<MedicoReguladorEmergenciaModel> _allEmergencias = [];
  List<HistoricoEmergenciaModel> _allHistorico = [];

  String _searchQuery = '';
  bool _isLoading = false;

  MedicoReguladorEmergencieViewModel(this._service);

  bool get isLoading => _isLoading;

  // Retorna as emergências ativas filtradas pela busca
  List<MedicoReguladorEmergenciaModel> get emergencias {
    if (_searchQuery.isEmpty) return _allEmergencias;
    final query = _searchQuery.toLowerCase();
    return _allEmergencias.where((e) {
      return e.numero.toLowerCase().contains(query) ||
          e.apelido.toLowerCase().contains(query) ||
          e.status.toLowerCase().contains(query) ||
          e.tipoLigacao.toLowerCase().contains(query);
    }).toList();
  }

  // Retorna o histórico filtrado pela busca
  List<HistoricoEmergenciaModel> get historico {
    if (_searchQuery.isEmpty) return _allHistorico;
    final query = _searchQuery.toLowerCase();
    return _allHistorico.where((h) {
      return h.numero.toLowerCase().contains(query) ||
          h.apelido.toLowerCase().contains(query) ||
          h.tipoLigacao.toLowerCase().contains(query) ||
          h.motivo.toLowerCase().contains(query) ||
          h.encerradoEm.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> loadEmergencias({bool silencioso = false}) async {
    if (!silencioso) {
      _isLoading = true;
      notifyListeners();
    }

    try {
      _allEmergencias = await _service.fetchEmergenciasAtivas();
    } catch (e) {
      debugPrint('Erro ao carregar emergências ativas do MR: $e');
      if (!silencioso) _allEmergencias = [];
    }

    try {
      _allHistorico = await _service.fetchHistorico();
    } catch (e) {
      debugPrint('Erro ao carregar histórico do MR: $e');
      if (!silencioso) _allHistorico = [];
    }

    if (!silencioso) {
      _isLoading = false;
    }

    notifyListeners();
  }

  /// Finaliza uma ocorrência cujo atendimento foi direcionado a outro órgão.
  Future<void> finalizarRiscoRelatado({
    required String occurrenceId,
    required String orgaoAcionado,
    required String retornoOrgao,
  }) async {
    await _service.finalizarRiscoRelatado(
      occurrenceId: occurrenceId,
      orgaoAcionado: orgaoAcionado,
      retornoOrgao: retornoOrgao,
    );

    await loadEmergencias(silencioso: true);
  }

  /// Finaliza o atendimento da ocorrência pelo Médico Regulador.
  Future<void> finalizarAtendimento(String occurrenceId) async {
    await _service.finalizarAtendimento(occurrenceId);

    await loadEmergencias(silencioso: true);
  }

  // Atualiza o termo de busca e notifica a View para reconstruir a tabela
  void filterSearch(String query) {
    _searchQuery = query.trim();
    notifyListeners();
  }
}