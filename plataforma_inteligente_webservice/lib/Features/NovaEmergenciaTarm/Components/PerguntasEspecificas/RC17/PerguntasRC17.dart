import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaJaSentiuAntes.dart';
import '../Components/PerguntaTeveAbaloEmocional.dart';
import '../Components/PerguntaEstaComFebre.dart';

import '../Components/PerguntaEstaComDorCorpo.dart';
import '../Components/PerguntaEstaComVomitos.dart';

class PerguntasRC17 extends StatelessWidget {
  const PerguntasRC17({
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
            PerguntaQuandoComecouDor(),
            const SizedBox(width: columnGap),
            PerguntaJaSentiuAntes(),
            const SizedBox(width: columnGap),
            PerguntaTeveAbaloEmocional(),
            const SizedBox(width: columnGap),
            PerguntaEstaComFebre(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaEstaComDorCorpo(),
            const SizedBox(width: columnGap),
            PerguntaEstaComVomitos(),
          ],
        ),
      ],
    );
  }
}