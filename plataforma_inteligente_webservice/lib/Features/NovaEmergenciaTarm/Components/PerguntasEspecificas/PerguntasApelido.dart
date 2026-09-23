import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';

import '../../NovaEmergenciaTarmViewModel.dart';


class PerguntasApelido extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasApelido({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    if (viewModel.apelido == null) {
      return const Text(
        '*Você ainda não escolheu um “Apelido” para essa ocorrência',
        style: TextStyle(
          color: Color(0xFF2D2D2D),
        ),
      );
    }

    switch (viewModel.apelido!) {
      case Apelidos.rc1:
        return _buildRc1();

      case Apelidos.rc2:
        return _buildRc2();

      case Apelidos.rc3:
        return _buildRc3();

      case Apelidos.rm9:
        return const Text(
          '*Não existem perguntas adicionais para “(RM9) Maus tratos',
          style: TextStyle(
            color: Color(0xFF2D2D2D),
          ),
        );

      case Apelidos.rm7:
        return const Text(
          '*Não existem perguntas adicionais para “(RM7) PCR',
          style: TextStyle(
            color: Color(0xFF2D2D2D),
          ),
        );

      case Apelidos.rm8:
        return const Text(
          '*Não existem perguntas adicionais para “(RM8) Remoção',
          style: TextStyle(
            color: Color(0xFF2D2D2D),
          ),
        );

      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildRc1() {
    return Column(
      children: [
        // estrutura específica do RC1
      ],
    );
  }

  Widget _buildRc2() {
    return Column(
      children: [
        // estrutura específica do RC2
      ],
    );
  }

  Widget _buildRc3() {
    return Column(
      children: [
        // estrutura específica do RC3
      ],
    );
  }
}