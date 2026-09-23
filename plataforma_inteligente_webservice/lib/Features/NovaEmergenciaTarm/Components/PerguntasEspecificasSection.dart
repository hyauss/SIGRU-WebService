import 'package:flutter/material.dart';

import '../NovaEmergenciaTarmViewModel.dart';
import 'PerguntasEspecificas/PerguntasApelido.dart';

class PerguntasEspecificasSection extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasEspecificasSection({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 32),

        const Text(
          'Perguntas específicas',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 24),

        PerguntasApelido(viewModel: viewModel),
      ],
    );
  }
}