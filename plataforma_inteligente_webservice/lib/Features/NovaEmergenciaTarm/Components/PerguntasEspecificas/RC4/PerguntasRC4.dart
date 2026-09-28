import 'package:flutter/material.dart';

import '../Components/PerguntaFazAlgumTratamento.dart';
import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaUsouDrogas.dart';
import '../Components/PerguntaTentouOuFalandoSeMatar.dart';
import '../Components/PerguntaEstaAgressivo.dart';
import '../Components/PerguntaEstaAgitadoInquieto.dart';
import '../Components/PerguntaPerdeuSentidos.dart';
import '../Components/PerguntaOrientadoConfuso.dart';

class PerguntasRC4 extends StatelessWidget {
  const PerguntasRC4({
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
            PerguntaTentouOuFalandoSeMatar(),
            const SizedBox(width: columnGap),
            PerguntaEstaAgressivo(),
            const SizedBox(width: columnGap),
            PerguntaEstaAgitadoInquieto(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaPerdeuSentidos(),
            const SizedBox(width: columnGap),
            PerguntaOrientadoConfuso(),
          ],
        ),
      ],
    );
  }
}