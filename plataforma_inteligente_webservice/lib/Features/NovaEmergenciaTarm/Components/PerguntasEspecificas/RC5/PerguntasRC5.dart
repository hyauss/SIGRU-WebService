import 'package:flutter/material.dart';

import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaFazAlgumTratamento.dart';
import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';
import '../Components/PerguntaQuantoTempoFaz.dart';
import '../Components/PerguntaDeformidadeBracoPerna.dart';
import '../Components/PerguntaTraumaNaCabeca.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRC5 extends StatelessWidget {
  const PerguntasRC5({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    const columnGap = 40.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaFazAlgumTratamento(),
            const SizedBox(width: columnGap),
            PerguntaUsouAlcool(),
            const SizedBox(width: columnGap),
            PerguntaUsouDrogas(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaQuantoTempoFaz(),
            const SizedBox(width: columnGap),
            PerguntaDeformidadeBracoPerna(),
            const SizedBox(width: columnGap),
            PerguntaTeveAlgumDesmaio(),
            const SizedBox(width: columnGap),
            PerguntaTraumaNaCabeca(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaOrientadoConfuso(),
          ],
        ),
      ],
    );
  }
}