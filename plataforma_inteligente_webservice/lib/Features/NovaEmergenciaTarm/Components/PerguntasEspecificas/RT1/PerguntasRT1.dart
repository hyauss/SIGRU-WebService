import 'package:flutter/material.dart';

import '../Components/PerguntaMergulhoComCabeca.dart';
import '../Components/PerguntaHouveTrauma.dart';
import '../Components/PerguntaPerdeuSentidos.dart';

import '../Components/PerguntaEspumaNaBoca.dart';
import '../Components/PerguntaEspumaNoNariz.dart';

class PerguntasRT1 extends StatelessWidget {
  const PerguntasRT1({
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
            PerguntaMergulhoComCabeca(),
            const SizedBox(width: columnGap),
            PerguntaHouveTrauma(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaEspumaNaBoca(),
            const SizedBox(width: columnGap),
            PerguntaEspumaNoNariz(),
          ],
        ),
      ],
    );
  }
}