import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/DefinirCondutaMrService.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/Models/HospitalModel.dart';


class DefinirCondutaMrViewModel extends ChangeNotifier {
    final DefinirCondutaMrService _service = DefinirCondutaMrService();

    NovaEmergenciaModel? occurrence;
    bool isLoading = false;
    bool isDefinindo = false;
    String? error;

    String? condutaSelecionada;
    String? hospitalSelecionado;

    final Set<String> pacientesSelecionados = {};

    bool get precisaSelecionarPacientes {
        return precisaSelecionarHospital &&
            (occurrence?.victims?.length ?? 0) > 1;
    }

    void alternarPaciente(String pacienteId, bool selecionado) {
        if (selecionado) {
            pacientesSelecionados.add(pacienteId);
        } else {
            pacientesSelecionados.remove(pacienteId);
        }

        notifyListeners();
    }

    Future<void> carregarEmergencia(String id) async {
        isLoading = true;
        error = null;
        notifyListeners();

        try {
            occurrence = await _service.buscarEmergencia(id);

            condutaSelecionada = null;
            hospitalSelecionado = null;
            pacientesSelecionados.clear();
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

    List<HospitalModel> hospitais = [];
    bool isLoadingHospitais = false;
    String? erroHospitais;

    Future<bool> definirCondutaEmergencia(String id) async {
        if (condutaSelecionada == null || condutaSelecionada!.isEmpty) {
            error = 'Por favor, selecione uma conduta.';
            notifyListeners();
            return false;
        }

        if (precisaSelecionarHospital) {
            if (hospitalSelecionado == null || hospitalSelecionado!.isEmpty) {
                error = 'Por favor, selecione um hospital.';
                notifyListeners();
                return false;
            }

            if (!hospitais.any((hospital) => hospital.id == hospitalSelecionado)) {
                error = 'Selecione um hospital válido.';
                notifyListeners();
                return false;
            }
        }

        if (precisaSelecionarPacientes) {
            if (pacientesSelecionados.isEmpty) {
                error = 'Selecione pelo menos um paciente para transporte.';
                notifyListeners();
                return false;
            }

            final idsValidos = occurrence!.victims!
                .map((paciente) => paciente.id)
                .toSet();

            if (!idsValidos.containsAll(pacientesSelecionados)) {
                error = 'Há pacientes selecionados que não pertencem à ocorrência.';
                notifyListeners();
                return false;
            }
        }

        isDefinindo = true;
        error = null;
        notifyListeners();

        try {
            final pacientesParaTransporte = <String>[];

            if (precisaSelecionarHospital) {
                if (precisaSelecionarPacientes) {
                    pacientesParaTransporte.addAll(pacientesSelecionados);
                } else if (occurrence?.victims?.length == 1) {
                    pacientesParaTransporte.add(occurrence!.victims!.first.id);
                }
            }

            await _service.definirConduta(
                id: id,
                conduta: condutaSelecionada!,
                hospital: precisaSelecionarHospital ? hospitalSelecionado : null,
                pacientesParaTransporte: pacientesParaTransporte,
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

    Future<void> carregarHospitais() async {
        isLoadingHospitais = true;
        erroHospitais = null;
        notifyListeners();

        try {
            hospitais = await _service.buscarHospitais();
        } catch (e) {
            hospitais = [];
            erroHospitais = 'Não foi possível carregar os hospitais: $e';
        } finally {
            isLoadingHospitais = false;
            notifyListeners();
        }
    }

    void alterarConduta(String? valor) {
        condutaSelecionada = valor;
        hospitalSelecionado = null;
        pacientesSelecionados.clear();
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

    bool get precisaSelecionarHospital {
        final conduta = condutaSelecionada?.toLowerCase() ?? '';

        return conduta.contains('transporte imediato');
    }
}