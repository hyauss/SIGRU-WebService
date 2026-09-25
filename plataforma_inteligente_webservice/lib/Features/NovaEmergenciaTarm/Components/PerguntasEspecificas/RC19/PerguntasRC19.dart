import 'package:flutter/material.dart';

import '../Components/PerguntaTemCostumeBeber.dart';
import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';

import '../Components/PerguntaEstaQuantoTempoSemAlcool.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaOrientadoConfuso.dart';
import '../Components/PerguntaBateuACabeca.dart';

import '../Components/PerguntaTemDoencaMental.dart';
import '../Components/PerguntaQualDoenca.dart';

class PerguntasRC19 extends StatelessWidget {
  const PerguntasRC19({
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
            PerguntaTemCostumeBeber(),
            const SizedBox(width: columnGap),
            PerguntaUsouAlcool(),
            const SizedBox(width: columnGap),
            PerguntaUsouDrogas(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaEstaQuantoTempoSemAlcool(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(),
            const SizedBox(width: columnGap),
            PerguntaBateuACabeca(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTemDoencaMental(),
            const SizedBox(width: columnGap),
            PerguntaQualDoenca(),
          ],
        ),
      ],
    );
  }
}