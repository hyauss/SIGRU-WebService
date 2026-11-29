import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Buttons/PrimaryButton.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Header/SigruHeader.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Text/TextDesignSystem.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/NovaEmergenciaTarmViewModel.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Buttons/ActionFormButton.dart';

import 'Components/DadosOcorrenciaSection.dart';
import 'Components/DadosPacienteSection.dart';
import 'Components/NovaEmergenciaCard.dart';
import 'Components/PerguntasEspecificasSection.dart';
import 'NovaEmergenciaTarmViewModel.dart';
import 'Components/BuscaEmergenciaSection.dart';
import '../../DesingSystem/Components/Modal/CancelamentoEmergenciaModal.dart';
import 'Components/MotivoDesistenciaSection.dart';

class NovaEmergenciaTarmView extends StatefulWidget {
  const NovaEmergenciaTarmView({super.key});

  @override
  State<NovaEmergenciaTarmView> createState() =>
      _NovaEmergenciaTarmViewState();
}

class _NovaEmergenciaTarmViewState
    extends State<NovaEmergenciaTarmView> {

  late final NovaEmergenciaTarmViewModel viewModel;

  @override
void initState() {
  super.initState();

  viewModel = NovaEmergenciaTarmViewModel();

  viewModel.gerarIdEmergencia();
}

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,

      body: SafeArea(
        child: Column(
          children: [

            // Header do Design System
            SigruHeader(),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 80,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      // Voltar + número da emergência
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [

                          IconButton(
                            onPressed: () async {
                              try {
                                await viewModel.descartarIdEmergencia();
                              } catch (e) {
                                debugPrint('Erro ao descartar reserva: $e');
                              }

                              if (context.mounted) {
                                Navigator.pop(context);
                              }
                            },
                            icon: const Icon(
                              Icons.arrow_back,
                            ),
                          ),

                          AnimatedBuilder(
                            animation: viewModel,
                            builder: (context, _) {
                              return Text(
                                viewModel.carregandoId
                                    ? 'Gerando número...'
                                    : viewModel.numeroEmergencia != null
                                        ? 'Emergência #${viewModel.numeroEmergencia}'
                                        : 'Número indisponível',
                                style: TextDesignSystem.pageHeader,
                              );
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Card principal
                      NovaEmergenciaCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [

                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Text(
                                  'Nova emergência',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 30,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                AnimatedBuilder(
                                  animation: Listenable.merge([
                                    viewModel,
                                    viewModel.telefoneSolicitanteController,
                                  ]),
                                  builder: (context, _) {
                                    return Row(
                                      children: [
                                        if (viewModel.mostrarBotaoRegistrar) ...[
                                          ActionFormButton(
                                            label: viewModel.isSalvando
                                                ? 'Registrando...'
                                                : 'Registrar',
                                            backgroundColor: const Color(0xFF354A9F),
                                            foregroundColor: Colors.white,
                                            onPressed: viewModel.isSalvando
                                                ? null
                                                : () async {
                                                    final sucesso =
                                                        await viewModel.salvarEmergencia(context);

                                                    if (sucesso && context.mounted) {
                                                      Navigator.pushNamedAndRemoveUntil(
                                                        context,
                                                        '/tarm_ativas',
                                                        (route) => false,
                                                      );
                                                    }
                                                  },
                                          ),

                                          const SizedBox(width: 60),
                                        ],

                                        ActionFormButton(
                                          label: 'Cancelar',
                                          backgroundColor: const Color(0xFFFF9D2E),
                                          foregroundColor: Colors.black,
                                          onPressed: () async {
                                            final cancelamentoConcluido = await showDialog<bool>(
                                                context: context,
                                                barrierDismissible: false,
                                                builder: (dialogContext) {
                                                    return CancelamentoEmergenciaModal(
                                                        onConfirmar: (motivo, descricao) async {
                                                            return await viewModel.salvarEmergencia(
                                                                context,
                                                                motivoCancelamento: motivo,
                                                                descricaoCancelamento: descricao,
                                                            );
                                                        },
                                                    );
                                                },
                                            );

                                            if (!context.mounted) return;

                                            if (cancelamentoConcluido == true) {
                                                Navigator.pushNamedAndRemoveUntil(
                                                    context,
                                                    '/tarm_ativas',
                                                    (route) => false,
                                                );
                                            }
                                        },
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),

                            AnimatedBuilder(
                              animation: viewModel,
                              builder: (context, child) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    DadosOcorrenciaSection(
                                      viewModel: viewModel,
                                    ),

                                    if (viewModel.mostrarBuscaEmergencia)
                                      BuscaEmergenciaSection(
                                        viewModel: viewModel,
                                      ),

                                    if (viewModel.mostrarMotivoDesistencia)
                                      MotivoDesistenciaSection(
                                        viewModel: viewModel,
                                      ),

                                    if (viewModel.mostrarDadosPaciente)
                                      DadosPacienteSection(
                                        viewModel: viewModel,
                                        mostrarRespostaAnterior:
                                            viewModel.mostrarRespostaAnterior,
                                      ),

                                    if (viewModel.isAtendimento || viewModel.isAmvImv)
                                      PerguntasEspecificasSection(
                                        viewModel: viewModel,
                                      ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}