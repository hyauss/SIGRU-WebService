import 'package:flutter/material.dart';

import '../Components/PerguntaAgressivoComOutros.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaOrientadoConfuso.dart';
import '../Components/PerguntaAgressivoComSi.dart';

import '../Components/PerguntaTentouOuFalandoSeMatar.dart';
import '../Components/PerguntaEstaAgitadoInquieto.dart';
import '../Components/PerguntaEstaAlimentado.dart';

import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';
import '../Components/PerguntaTemDoencaMental.dart';
import '../Components/PerguntaQualDoenca.dart';

class PerguntasRC9 extends StatelessWidget {
  const PerguntasRC9({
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
            PerguntaAgressivoComOutros(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(),
            const SizedBox(width: columnGap),
            PerguntaAgressivoComSi(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTentouOuFalandoSeMatar(),
            const SizedBox(width: columnGap),
            PerguntaEstaAgitadoInquieto(),
            const SizedBox(width: columnGap),
            PerguntaEstaAlimentado(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaUsouAlcool(),
            const SizedBox(width: columnGap),
            PerguntaUsouDrogas(),
            const SizedBox(width: columnGap),
            PerguntaTemDoencaMental(),
            const SizedBox(width: columnGap),
            PerguntaQualDoenca(),
          ],
        ),
      ],
    );
  }
}