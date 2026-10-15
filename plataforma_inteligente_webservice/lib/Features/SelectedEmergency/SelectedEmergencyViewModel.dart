import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyService.dart';

class SelectedEmergencyViewModel extends ChangeNotifier {
  final SelectedEmergencyService selectedEmergencyService;
  bool isLoading = false;
  String? error;
  NovaEmergenciaModel? occurrence;

  List<NovaEmergenciaModel> cobrancas = [];
  bool isLoadingCobrancas = false;
  String? cobrancasError;

  NovaEmergenciaModel? emergenciaAssociada;

  NovaEmergenciaModel? desistencia;

  SelectedEmergencyViewModel(this.selectedEmergencyService,);

  Future<void> getEmergencyById(String id) async {
    isLoading = true;
    error = null;
    occurrence = null;
    emergenciaAssociada = null;
    notifyListeners();

    try {
        final response = await selectedEmergencyService.getEmergencyById(id);
        occurrence = response;
        notifyListeners();

        final idAssociado = response.ocorrenciaAssociadaId;

        if (idAssociado != null && idAssociado.isNotEmpty) {
            await getEmergenciaAssociada(idAssociado);
        }
    } catch (e) {
        error = e.toString();
    } finally {
        isLoading = false;
        notifyListeners();
    }
  }

  Future<void> getCobrancas(String id) async {
    isLoadingCobrancas = true;
    cobrancasError = null;
    cobrancas = [];
    notifyListeners();

    try {
      cobrancas = await selectedEmergencyService.getCobrancas(id);
    } catch (e) {
      cobrancasError = e.toString();
    } finally {
      isLoadingCobrancas = false;
      notifyListeners();
    }
  }

  Future<void> getEmergenciaAssociada(String id) async {
    try {
        emergenciaAssociada =
            await selectedEmergencyService.getEmergencyById(id);

        notifyListeners();
    } catch (e) {
        debugPrint('Erro ao buscar emergência associada: $e');
    }
  }

  Future<void> getDesistencia(String id) async {
    desistencia = null;
    notifyListeners();

    try {
      debugPrint('[DESISTENCIA] Buscando solicitação para: $id');
      desistencia = await selectedEmergencyService.getDesistencia(id);
      debugPrint(
            '[DESISTENCIA] Resultado: ${desistencia?.id ?? "null"}',
        );
    } catch (e) {
      debugPrint('Erro ao buscar desistência: $e');
    }

    notifyListeners();
  }
}
