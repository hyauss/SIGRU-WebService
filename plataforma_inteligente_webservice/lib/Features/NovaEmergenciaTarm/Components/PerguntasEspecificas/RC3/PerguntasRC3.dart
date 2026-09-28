import 'package:flutter/material.dart';

import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaCostumaSentirFaltaAr.dart';
import '../Components/PerguntaUsoMedicacaoFaltaAr.dart';
import '../Components/PerguntaHouveMelhoraRemedio.dart';
import '../Components/PerguntaFazAlgumTratamento.dart';

class PerguntasRC3 extends StatelessWidget {
  const PerguntasRC3({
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
            PerguntaCostumaSentirFaltaAr(),
            const SizedBox(width: columnGap),
            PerguntaUsoMedicacaoFaltaAr(),
            const SizedBox(width: columnGap),
            PerguntaHouveMelhoraRemedio(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaFazAlgumTratamento(),
          ],
        ),
      ],
    );
  }
}