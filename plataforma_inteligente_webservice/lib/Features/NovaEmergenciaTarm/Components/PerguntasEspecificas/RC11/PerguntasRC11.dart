import 'package:flutter/material.dart';

import '../Components/PerguntaQuantasVezes.dart';
import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaUrinouHoje.dart';
import '../Components/PerguntaConsegueAndar.dart';

import '../Components/PerguntaFezesVomitoComSangue.dart';
import '../Components/PerguntaSenteAlgumaDor.dart';
import '../Components/PerguntaQueDorEstaSentindo.dart';

class PerguntasRC11 extends StatelessWidget {
  const PerguntasRC11({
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
            PerguntaQuantasVezes(),
            const SizedBox(width: columnGap),
            PerguntaTeveAlgumDesmaio(),
            const SizedBox(width: columnGap),
            PerguntaUrinouHoje(),
            const SizedBox(width: columnGap),
            PerguntaConsegueAndar(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaFezesVomitoComSangue(),
            const SizedBox(width: columnGap),
            PerguntaSenteAlgumaDor(),
            const SizedBox(width: columnGap),
            PerguntaQueDorEstaSentindo(),
          ],
        ),
      ],
    );
  }
}