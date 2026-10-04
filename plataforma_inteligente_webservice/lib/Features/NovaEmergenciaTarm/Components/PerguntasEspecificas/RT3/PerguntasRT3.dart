import 'package:flutter/material.dart';

import '../Components/PerguntaHaFogoFumaca.dart';
import '../Components/PerguntaRedeEletricaAfetada.dart';
import '../Components/PerguntaHaRiscoDesabamento.dart';
import '../Components/PerguntaHaVazamentoAlgumaCoisa.dart';

class PerguntasRT3 extends StatelessWidget {
  const PerguntasRT3({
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
            PerguntaHaFogoFumaca(),
            const SizedBox(width: columnGap),
            PerguntaRedeEletricaAfetada(),
            const SizedBox(width: columnGap),
            PerguntaHaRiscoDesabamento(),
            const SizedBox(width: columnGap),
            PerguntaHaVazamentoAlgumaCoisa(),
          ],
        ),
      ],
    );
  }
}