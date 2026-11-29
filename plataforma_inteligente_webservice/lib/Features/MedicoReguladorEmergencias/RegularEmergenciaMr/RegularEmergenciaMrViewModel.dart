import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'RegularEmergenciaMrService.dart';

class RegularEmergenciaMrViewModel extends ChangeNotifier {
    final RegularEmergenciaMrService _service = RegularEmergenciaMrService();

    NovaEmergenciaModel? occurrence;

    bool isRegulando = false;
    String? erroRegulacao;
    bool isLoading = false;
    String? error;
    bool isCancelando = false;
    String? erroCancelamento;

    String? gravidadeSelecionada;
    String? tipoAmbulanciaSelecionada;

    final List<String> gravidades = [
        'Vermelho',
        'Amarelo',
        'Verde',
        'Azul',
    ];

    final List<String> tiposAmbulancia = [
        'Unidade de Suporte Avançado',
        'Unidade de Suporte Básico',
        'Equipe de Aeromédico',
        'Equipe de Embarcação',
        'Motolância',
        'Veículo de Intervenção Rápida',
    ];

    bool get isBaixaGravidade =>
      gravidadeSelecionada == 'Verde' ||
      gravidadeSelecionada == 'Azul';

    bool get precisaSelecionarAmbulancia =>
      gravidadeSelecionada == 'Vermelho' ||
      gravidadeSelecionada == 'Amarelo';

    bool get podeExibirBotaoRegular {
        return precisaSelecionarAmbulancia &&
            tipoAmbulanciaSelecionada != null;
    }

    Future<void> carregarEmergencia(String id) async {
        isLoading = true;
        error = null;
        notifyListeners();

        try {
            occurrence = await _service.buscarEmergencia(id);

            gravidadeSelecionada = null;
            tipoAmbulanciaSelecionada = null;
        } catch (e) {
            error = e.toString();
        } finally {
            isLoading = false;
            notifyListeners();
        }
    }

    Future<bool> regularEmergencia(String id) async {
        if (isRegulando || !podeExibirBotaoRegular) {
            return false;
        }

        isRegulando = true;
        erroRegulacao = null;
        notifyListeners();

        try {
            await _service.regularEmergencia(
                id: id,
                gravidade: gravidadeSelecionada!,
                tipoAmbulancia: tipoAmbulanciaSelecionada!,
            );

            return true;
        } catch (e) {
            erroRegulacao = e.toString();
            return false;
        } finally {
            isRegulando = false;
            notifyListeners();
        }
    }

    Future<bool> cancelarEmergencia({
        required String id,
        required String motivo,
        required String descricao,
    }) async {
        if (isCancelando) {
            return false;
        }

        isCancelando = true;
        erroCancelamento = null;
        notifyListeners();

        try {
            await _service.cancelarEmergencia(
                id: id,
                gravidade: gravidadeSelecionada,
                motivo: motivo,
                descricao: descricao,
            );

            return true;
        } catch (e) {
            erroCancelamento = e.toString();
            debugPrint('ERRO AO CANCELAR PELO MR: $e');
            return false;
        } finally {
            isCancelando = false;
            notifyListeners();
        }
    }

    void alterarGravidade(String? valor) {
        gravidadeSelecionada = valor;

        if (!precisaSelecionarAmbulancia) {
        tipoAmbulanciaSelecionada = null;
        }

        notifyListeners();
    }

    void alterarTipoAmbulancia(String? valor) {
        tipoAmbulanciaSelecionada = valor;
        notifyListeners();
    }

    void selecionarGravidade(String? valor) {
        gravidadeSelecionada = valor;
        tipoAmbulanciaSelecionada = null;
        notifyListeners();
    }
}