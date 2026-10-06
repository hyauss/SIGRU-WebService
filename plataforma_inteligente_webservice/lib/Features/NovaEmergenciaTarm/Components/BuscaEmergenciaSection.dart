import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/DesingSystem/Components/RadioField/RadioFieldComponent.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/TextField/TextFieldComponent.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../NovaEmergenciaTarmViewModel.dart';
import '../Models/EmergenciaModel.dart';

class BuscaEmergenciaSection extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const BuscaEmergenciaSection({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final telefoneMask = MaskTextInputFormatter(
      mask: '(##) #####-####',
      filter: {
        '#': RegExp(r'[0-9]'),
      },
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 24),

        const Text(
          'Escolha a emergência que está solicitando brevidade',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 24),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BUSCA POR
            Expanded(
              flex: 1,
              child: RadioFieldComponent<String>(
                label: 'Busca por:',
                direction: Axis.vertical,
                items: const [
                  RadioFieldItem(
                    value: 'telefone',
                    label: 'Telefone do solicitante',
                  ),
                  RadioFieldItem(
                    value: 'nome',
                    label: 'Nome do solicitante',
                  ),
                  RadioFieldItem(
                    value: 'logradouro',
                    label: 'Logradouro',
                  ),
                ],
                value: viewModel.tipoBuscaEmergencia,
                onChanged: viewModel.alterarTipoBuscaEmergencia,
              ),
            ),

            const SizedBox(width: 40),

            // CAMPO + BOTÕES
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFieldComponent(
                    label: viewModel.labelCampoBuscaEmergencia,
                    controller: viewModel.buscaEmergenciaController,
                    keyboardType: viewModel.tipoBuscaEmergencia == 'telefone'
                        ? TextInputType.phone
                        : TextInputType.text,
                    inputFormatter: viewModel.tipoBuscaEmergencia == 'telefone'
                        ? telefoneMask
                        : null,
                  ),

                  Row(
                    children: [
                        OutlinedButton(
                        onPressed: viewModel.limparBuscaEmergencia,
                        style: OutlinedButton.styleFrom(
                            minimumSize: const Size(110, 52),
                            padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                            ),
                            side: const BorderSide(
                            color: Color(0xFF2D2D2D),
                            width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            ),
                            foregroundColor: const Color(0xFF2D2D2D),
                            textStyle: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            ),
                        ),
                        child: const Text('Limpar'),
                        ),

                        const Spacer(),

                        ElevatedButton(
                            onPressed: viewModel.buscarEmergencias,
                            style: ElevatedButton.styleFrom(
                                minimumSize: const Size(130, 52),
                                padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 14,
                                ),
                                backgroundColor: Colors.black,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                                ),
                            ),
                            child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                Text(
                                    'Buscar',
                                    style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    ),
                                ),
                                SizedBox(width: 10),
                                Icon(
                                    Icons.search,
                                    size: 22,
                                ),
                                ],
                            ),
                            ),
                    ],
                    ),
                ],
              ),
            ),

            const SizedBox(width: 24),

            Expanded(
              flex: 2,
              child: viewModel.emergenciasEncontradas.isNotEmpty
                  ? Column(
                      children: viewModel.emergenciasEncontradas
                          .map(
                            (emergencia) => _EmergenciaResultado(
                              emergencia: emergencia,
                              selecionada:
                                  viewModel.emergenciaSelecionada == emergencia,
                              onSelected: () {
                                viewModel.selecionarEmergencia(emergencia);
                              },
                            ),
                          )
                          .toList(),
                    )
                  : viewModel.buscaEmergenciaRealizada
                      ? const _NenhumaEmergenciaEncontrada()
                      : const SizedBox.shrink(),
            ),
          ],
        ),
      ],
    );
  }
}

class _EmergenciaResultado extends StatelessWidget {
  final EmergenciaModel emergencia;
  final bool selecionada;
  final VoidCallback onSelected;

  const _EmergenciaResultado({
    required this.emergencia,
    required this.selecionada,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelected,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: selecionada
                ? Colors.black
                : const Color(0xFFD8DADC),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: _InformacaoResultado(
                label: 'Telefone do solicitante',
                valor: emergencia.telefoneSolicitante,
              ),
            ),

            const SizedBox(width: 24),

            Expanded(
              child: _InformacaoResultado(
                label: 'Apelido',
                valor: emergencia.apelido,
              ),
            ),

            const SizedBox(width: 24),

            Expanded(
              flex: 2,
              child: _InformacaoResultado(
                label: 'Logradouro',
                valor: emergencia.logradouro,
              ),
            ),

            Radio<bool>(
              value: true,
              groupValue: selecionada,
              onChanged: (_) {
                onSelected();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InformacaoResultado extends StatelessWidget {
  final String label;
  final String valor;

  const _InformacaoResultado({
    required this.label,
    required this.valor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            color: Color(0xFF6B6B6B),
          ),
        ),

        const SizedBox(height: 4),

        Text(
          valor,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _NenhumaEmergenciaEncontrada extends StatelessWidget {
  const _NenhumaEmergenciaEncontrada();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'lib/DesingSystem/Assets/Icons/baseline-content-paste-off.png',
              width: 64,
              height: 64,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 24),

            const Text(
              'Não foi encontrada nenhuma emergência',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}