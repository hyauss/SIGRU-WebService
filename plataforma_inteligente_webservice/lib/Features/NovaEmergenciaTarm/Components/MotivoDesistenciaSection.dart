import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/TextField/TextFieldComponent.dart';

import '../NovaEmergenciaTarmViewModel.dart';

class MotivoDesistenciaSection extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const MotivoDesistenciaSection({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: TextFieldComponent(
        label: 'Motivo da desistência*',
        controller: viewModel.motivoDesistenciaController,
        maxLines: 3,
        bottomPadding: 24,
      ),
    );
  }
}