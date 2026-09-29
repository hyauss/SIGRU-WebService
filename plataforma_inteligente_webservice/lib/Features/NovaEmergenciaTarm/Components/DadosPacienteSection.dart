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
      padding: const EdgeInsets.only(top: 4),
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
                onChanged: (value) {
                  viewModel.alterarComoEstaFala(value);
                },
              ),
            ),
            // respostaAnterior(
            //   viewModel.emergenciaSelecionada?.falaDoPaciente,
            // ),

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
            // respostaAnterior(
            //   viewModel.emergenciaSelecionada?.consegueFalar,
            // ),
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
            // respostaAnterior(
            //   viewModel.emergenciaSelecionada?.mexeOsBracos,
            // ),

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
            // respostaAnterior(
            //   viewModel.emergenciaSelecionada?.mexeAsPernas,
            // ),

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
            // respostaAnterior(
            //   viewModel.emergenciaSelecionada?.estaSangrando,
            // ),

            const SizedBox(width: columnGap),

            if (viewModel.mostrarQuantoEOndeSangrando) ...[
              Expanded(
                child: TextFieldComponent(
                  label: 'Quanto e onde está sangrando?',
                  onChanged: (value) {
                    viewModel.alterarQuantoEOndeSangrando(value);
                  },
                ),
              ),
              // respostaAnterior(
              //   viewModel.emergenciaSelecionada?.quantoOndeSangrando,
              // ),
            ],
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: TextFieldComponent(
                label: 'Como está a respiração do paciente?',
                onChanged: (value) {
                  viewModel.alterarRespiracaoPaciente(value);
                },
              ),
            ),
            // respostaAnterior(
            //   viewModel.emergenciaSelecionada?.respiracaoPaciente,
            // ),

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
            // respostaAnterior(
            //   viewModel.emergenciaSelecionada?.estaComFaltaDeAr,
            // ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: TextFieldComponent(
                label: 'Cor da pele normal?',
                onChanged: (value) {
                  viewModel.alterarCorPeleNormal(value);
                },
              ),
            ),
            // respostaAnterior(
            //   viewModel.emergenciaSelecionada?.corPeleNormal,
            // ),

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
            // respostaAnterior(
            //   viewModel.emergenciaSelecionada?.peleQuenteOuFria,
            // ),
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
                onChanged: (value) {
                  viewModel.alterarQueixasAdicionais(value);
                },
              ),
            ),
            // respostaAnterior(
            //   viewModel.emergenciaSelecionada?.queixasAdicionais,
            // ),
          ],
        ),
      ],
    );
  }
}