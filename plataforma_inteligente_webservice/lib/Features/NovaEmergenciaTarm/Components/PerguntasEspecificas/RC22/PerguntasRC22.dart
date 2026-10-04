import 'package:flutter/material.dart';

import '../Components/PerguntaTemDorToracica.dart';
import '../Components/PerguntaTeveAbaloEmocional.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaTemAlgumaDoencaCoracao.dart';

import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaEstaQuantoTempoSemAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';
import '../Components/PerguntaEstaQuantoTempoSemDrogas.dart';

class PerguntasRC22 extends StatelessWidget {
  const PerguntasRC22({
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
            PerguntaTemDorToracica(),
            const SizedBox(width: columnGap),
            PerguntaTeveAbaloEmocional(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaTemAlgumaDoencaCoracao(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaUsouAlcool(),
            const SizedBox(width: columnGap),
            PerguntaEstaQuantoTempoSemAlcool(),
            const SizedBox(width: columnGap),
            PerguntaUsouDrogas(),
            const SizedBox(width: columnGap),
            PerguntaEstaQuantoTempoSemDrogas(),
          ],
        ),
      ],
    );
  }
}