import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/RadioField/RadioFieldComponent.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/TextField/TextFieldComponent.dart';

import '../NovaEmergenciaTarmViewModel.dart';

class DadosPacienteSection extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;
  final bool mostrarRespostaAnterior;

  const DadosPacienteSection({
    super.key,
    required this.viewModel,
    this.mostrarRespostaAnterior = false,
  });

  Widget respostaAnterior(String? resposta) {
    if (!mostrarRespostaAnterior || resposta == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.zero,
      child: Text(
        'Resposta anterior: "$resposta"',
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontStyle: FontStyle.italic,
          color: Color(0xFF2D2D2D),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const columnGap = 40.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 32),

        const Text(
          'Dados do paciente',
          style: TextStyle(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFieldComponent(
                    label: 'Como está a fala do paciente?',
                    bottomPadding: mostrarRespostaAnterior ? 8 : 24,
                    onChanged: (value) {
                      viewModel.alterarComoEstaFala(value);
                    },
                  ),
                  respostaAnterior(
                    viewModel.emergenciaSelecionada?.falaDoPaciente,
                  ),
                ],
              ),
            ),

            const SizedBox(width: columnGap),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RadioFieldComponent<String>(
                    label: 'Consegue falar?',
                    bottomPadding: mostrarRespostaAnterior ? 8 : 24,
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
                  respostaAnterior(
                    viewModel.emergenciaSelecionada?.consegueFalar,
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RadioFieldComponent<String>(
                    label: 'Mexe os braços?',
                    bottomPadding: mostrarRespostaAnterior ? 8 : 24,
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
                  respostaAnterior(
                    viewModel.emergenciaSelecionada?.mexeOsBracos,
                  ),
                ],
              ),
            ),

            const SizedBox(width: columnGap),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RadioFieldComponent<String>(
                    label: 'Mexe as pernas?',
                    bottomPadding: mostrarRespostaAnterior ? 8 : 24,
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
                  respostaAnterior(
                    viewModel.emergenciaSelecionada?.mexeAsPernas,
                  ),
                ],
              ),
            ),

            const SizedBox(width: columnGap),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RadioFieldComponent<String>(
                    label: 'Está sangrando?',
                    bottomPadding: mostrarRespostaAnterior ? 8 : 24,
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
                  respostaAnterior(
                    viewModel.emergenciaSelecionada?.estaSangrando,
                  ),
                ],
              ),
            ),

            if (viewModel.mostrarQuantoEOndeSangrando) ...[
              const SizedBox(width: columnGap),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFieldComponent(
                      label: 'Quanto e onde está sangrando?',
                      bottomPadding: mostrarRespostaAnterior ? 8 : 24,
                      onChanged: (value) {
                        viewModel.alterarQuantoEOndeSangrando(value);
                      },
                    ),
                    respostaAnterior(
                      viewModel
                          .emergenciaSelecionada
                          ?.quantoOndeSangrando,
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),

        const SizedBox(height: 16),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFieldComponent(
                    label: 'Como está a respiração do paciente?',
                    bottomPadding: mostrarRespostaAnterior ? 8 : 24,
                    onChanged: (value) {
                      viewModel.alterarRespiracaoPaciente(value);
                    },
                  ),
                  respostaAnterior(
                    viewModel
                        .emergenciaSelecionada
                        ?.respiracaoPaciente,
                  ),
                ],
              ),
            ),

            const SizedBox(width: columnGap),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RadioFieldComponent<String>(
                    label: 'Está com falta de ar?',
                    bottomPadding: mostrarRespostaAnterior ? 8 : 24,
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
                  respostaAnterior(
                    viewModel
                        .emergenciaSelecionada
                        ?.estaComFaltaDeAr,
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFieldComponent(
                    label: 'Cor da pele normal?',
                    bottomPadding: mostrarRespostaAnterior ? 8 : 24,
                    onChanged: (value) {
                      viewModel.alterarCorPeleNormal(value);
                    },
                  ),
                  respostaAnterior(
                    viewModel.emergenciaSelecionada?.corPeleNormal,
                  ),
                ],
              ),
            ),

            const SizedBox(width: columnGap),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RadioFieldComponent<String>(
                    label: 'Pele quente ou fria?',
                    bottomPadding: mostrarRespostaAnterior ? 8 : 24,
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
                  respostaAnterior(
                    viewModel
                        .emergenciaSelecionada
                        ?.peleQuenteOuFria,
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFieldComponent(
                    label: 'Queixas adicionais',
                    maxLines: 3,
                    bottomPadding: mostrarRespostaAnterior ? 8 : 24,
                    onChanged: (value) {
                      viewModel.alterarQueixasAdicionais(value);
                    },
                  ),
                  respostaAnterior(
                    viewModel
                        .emergenciaSelecionada
                        ?.queixasAdicionais,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}