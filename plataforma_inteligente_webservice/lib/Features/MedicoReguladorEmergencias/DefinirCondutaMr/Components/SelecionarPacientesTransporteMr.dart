import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/DefinirCondutaMrViewModel.dart';

class SelecionarPacientesTransporteMr extends StatelessWidget {
    final DefinirCondutaMrViewModel viewModel;

    const SelecionarPacientesTransporteMr({
        super.key,
        required this.viewModel,
    });

    @override
    Widget build(BuildContext context) {
        if (!viewModel.precisaSelecionarPacientes) {
            return const SizedBox.shrink();
        }

        final pacientes = viewModel.occurrence!.victims!;

        return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                const Text(
                    'Quais pacientes devem ser levados?',
                    style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                    ),
                ),

                const SizedBox(height: 12),

                ...pacientes.asMap().entries.map((entry) {
                    final index = entry.key;
                    final paciente = entry.value;

                    final nome = paciente.name?.trim();

                    return CheckboxListTile(
                        value: viewModel.pacientesSelecionados.contains(
                            paciente.id,
                        ),
                        onChanged: (selecionado) {
                            viewModel.alternarPaciente(
                                paciente.id,
                                selecionado ?? false,
                            );
                        },
                        title: Text(
                            nome != null && nome.isNotEmpty
                                ? nome
                                : 'Paciente ${index + 1}',
                            style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 14,
                            ),
                        ),
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        dense: true,
                        activeColor: const Color(0xFF29439A),
                    );
                }),
            ],
        );
    }
}