import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/DefiniriCondutaMrService.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';


class DefinirCondutaMrViewModel extends ChangeNotifier {
    final DefiniriCondutaMrService _service = DefiniriCondutaMrService();

    NovaEmergenciaModel? occurrence;
    bool isLoading = false;
    bool isDefinindo = false;
    String? error;

    String? condutaSelecionada;
    String? hospitalSelecionado;

    Future<void> carregarEmergencia(String id) async {
        isLoading = true;
        error = null;
        notifyListeners();

        try {
            occurrence = await _service.buscarEmergencia(id);

            condutaSelecionada = null;
            hospitalSelecionado = null;
        } catch (e) {
            error = e.toString();
        } finally {
            isLoading = false;
            notifyListeners();
        }
    }

    final List<String> condutas = [
        'Tratamento no local',
        'Transporte imediato - Vaga normal',
        'Transporte imediato - Vaga zero',
    ];

    final List<String> hospitais = [
        'UPA1',
        'UPA2',
        'UPA3',
    ];

    Future<bool> definirCondutaEmergencia(String id) async {
        if (condutaSelecionada == null || condutaSelecionada!.isEmpty) {
            error = 'Por favor, selecione uma conduta.';
            notifyListeners();
            return false;
        }

        if (hospitalSelecionado == null || hospitalSelecionado!.isEmpty) {
            error = 'Por favor, selecione um hospital.';
            notifyListeners();
            return false;
        }

        isDefinindo = true;
        error = null;
        notifyListeners();

        try {
            await _service.definirConduta(
                id: id,
                conduta: condutaSelecionada!,
                hospital: hospitalSelecionado!,
            );

            return true;
        } catch (e) {
            error = e.toString();
            return false;
        } finally {
            isDefinindo = false;
            notifyListeners();
        }
    }

    void alterarConduta(String? valor) {
        condutaSelecionada = valor;
        notifyListeners();
    }

    void alterarHospital(String? valor) {
        hospitalSelecionado = valor;
        notifyListeners();
    }

    void selecionarGravidade(String? valor) {
        condutaSelecionada = valor;
        hospitalSelecionado = null;
        notifyListeners();
    }
}