import 'package:flutter/material.dart';

import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaCorDoSangue.dart';
import '../Components/PerguntaQuandoIniciouSangramento.dart';
import '../Components/PerguntaQuantosEpisodios.dart';

import '../Components/PerguntaJaTeveSangramentosAnteriores.dart';
import '../Components/PerguntaTemCostumeBeber.dart';
import '../Components/PerguntaFezesVomitoComSangue.dart';
import '../Components/PerguntaQuantidadeEncharcaToalha.dart';

class PerguntasRC18 extends StatelessWidget {
  const PerguntasRC18({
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
            PerguntaTeveAlgumDesmaio(),
            const SizedBox(width: columnGap),
            PerguntaCorDoSangue(),
            const SizedBox(width: columnGap),
            PerguntaQuandoIniciouSangramento(),
            const SizedBox(width: columnGap),
            PerguntaQuantosEpisodios(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaJaTeveSangramentosAnteriores(),
            const SizedBox(width: columnGap),
            PerguntaTemCostumeBeber(),
            const SizedBox(width: columnGap),
            PerguntaFezesVomitoComSangue(),
            const SizedBox(width: columnGap),
            PerguntaQuantidadeEncharcaToalha(),
          ],
        ),
      ],
    );
  }
}