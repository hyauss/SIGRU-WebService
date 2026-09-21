import 'package:flutter/material.dart';

import '../ViewModel/NovaEmergenciaTarmViewModel.dart';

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

        Text(
          'Perguntas específicas',
          style: Theme.of(context).textTheme.titleLarge,
        ),

        const SizedBox(height: 24),

        const Text(
          'As perguntas específicas serão adicionadas aqui.',
        ),
      ],
    );
  }
}