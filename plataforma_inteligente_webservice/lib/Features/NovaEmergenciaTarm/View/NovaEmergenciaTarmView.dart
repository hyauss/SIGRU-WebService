import 'package:flutter/material.dart';

import '../ViewModel/NovaEmergenciaTarmViewModel.dart';

import '../Components/DadosOcorrenciaSection.dart';
import '../Components/DadosPacienteSection.dart';
import '../Components/PerguntasEspecificasSection.dart';
import '../Components/NovaEmergenciaCard.dart';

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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),

      body: SafeArea(
        child: Column(
          children: [

            // Header
            Container(
              height: 72,
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    'SIGRU',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Desconectar',
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),

                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 1200,
                      ),

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.stretch,

                        children: [

                          // Voltar + número da emergência
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,

                            children: [

                              IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },

                                icon: const Icon(
                                  Icons.arrow_back,
                                ),
                              ),

                              Text(
                                'Emergência #123',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium,
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // Card principal
                          NovaEmergenciaCard(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.stretch,

                              children: [

                                Text(
                                  'Nova emergência',
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 30,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                const SizedBox(height: 24),

                                DadosOcorrenciaSection(
                                  viewModel: viewModel,
                                ),

                                DadosPacienteSection(
                                  viewModel: viewModel,
                                ),

                                PerguntasEspecificasSection(
                                  viewModel: viewModel,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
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