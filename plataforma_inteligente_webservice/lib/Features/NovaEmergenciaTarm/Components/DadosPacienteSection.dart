import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/TextField/TextFieldComponent.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/RadioField/RadioFieldComponent.dart';

import '../NovaEmergenciaTarmViewModel.dart';

class DadosPacienteSection extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const DadosPacienteSection({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    const columnGap = 40.0;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 32),

        Text(
          'Dados do paciente',
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 24),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: TextFieldComponent(
                label: 'Como está a fala do paciente?',
              ),
            ),

            const SizedBox(width: columnGap),

            Expanded(
              child: RadioFieldComponent<String>(
                label: 'Consegue falar?',
                items: const [
                  RadioFieldItem(
                    value: 'sim',
                    label: 'Sim',
                  ),
                  RadioFieldItem(
                    value: 'nao',
                    label: 'Não',
                  ),
                ],
                value: viewModel.consegueFalar,
                onChanged: (value) {
                  viewModel.alterarConsegueFalar(value);
                },
              ),
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: RadioFieldComponent<String>(
                label: 'Mexe os braços?',
                items: const [
                  RadioFieldItem(
                    value: 'sim',
                    label: 'Sim',
                  ),
                  RadioFieldItem(
                    value: 'nao',
                    label: 'Não',
                  ),
                ],
                value: viewModel.mexeOsBracos,
                onChanged: (value) {
                  viewModel.alterarMexeOsBracos(value);
                },
              ),
            ),

            const SizedBox(width: columnGap),

            Expanded(
              child: RadioFieldComponent<String>(
                label: 'Mexe as pernas?',
                items: const [
                  RadioFieldItem(
                    value: 'sim',
                    label: 'Sim',
                  ),
                  RadioFieldItem(
                    value: 'nao',
                    label: 'Não',
                  ),
                ],
                value: viewModel.mexeAsPernas,
                onChanged: (value) {
                  viewModel.alterarMexeAsPernas(value);
                },
              ),
            ),

            const SizedBox(width: columnGap),

            Expanded(
              child: RadioFieldComponent<String>(
                label: 'Está sangrando?',
                items: const [
                  RadioFieldItem(
                    value: 'sim',
                    label: 'Sim',
                  ),
                  RadioFieldItem(
                    value: 'nao',
                    label: 'Não',
                  ),
                ],
                value: viewModel.estaSangrando,
                onChanged: (value) {
                  viewModel.alterarEstaSangrando(value);
                },
              ),
            ),

            const SizedBox(width: columnGap),

            Expanded(
              child: TextFieldComponent(
                label: 'Quanto e onde está sangrando?',
              ),
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: TextFieldComponent(
                label: 'Como está a respiração do paciente?',
              ),
            ),

            const SizedBox(width: columnGap),

            Expanded(
              child: RadioFieldComponent<String>(
                label: 'Está com falta de ar?',
                items: const [
                  RadioFieldItem(
                    value: 'sim',
                    label: 'Sim',
                  ),
                  RadioFieldItem(
                    value: 'nao',
                    label: 'Não',
                  ),
                ],
                value: viewModel.estaComFaltaDeAr,
                onChanged: (value) {
                  viewModel.alterarEstaComFaltaDeAr(value);
                },
              ),
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: TextFieldComponent(
                label: 'Cor da pele normal?',
              ),
            ),

            const SizedBox(width: columnGap),

            Expanded(
              child: RadioFieldComponent<String>(
                label: 'Pele quente ou fria?',
                items: const [
                  RadioFieldItem(
                    value: 'quente',
                    label: 'Quente',
                  ),
                  RadioFieldItem(
                    value: 'fria',
                    label: 'Fria',
                  ),
                ],
                value: viewModel.peleQuenteOuFria,
                onChanged: (value) {
                  viewModel.alterarPeleQuenteOuFria(value);
                },
              ),
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: TextFieldComponent(
                label: 'Queixas adicionais',
                maxLines: 3,
              ),
            ),
          ],
        ),
      ],
    );
  }
}