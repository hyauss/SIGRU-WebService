import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaConsegueMexerCabeca.dart';
import '../Components/PerguntaDorDeCabeca.dart';
import '../Components/PerguntaLuzIncomoda.dart';

import '../Components/PerguntaTevePancadaPescoco.dart';
import '../Components/PerguntaManchaVermelhaCorpo.dart';
import '../Components/PerguntaOndeEstaMancha.dart';

class PerguntasRC14 extends StatelessWidget {
  const PerguntasRC14({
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
            PerguntaConsegueMexerCabeca(),
            const SizedBox(width: columnGap),
            PerguntaDorDeCabeca(),
            const SizedBox(width: columnGap),
            PerguntaLuzIncomoda(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaTevePancadaPescoco(),
            const SizedBox(width: columnGap),
            PerguntaManchaVermelhaCorpo(),
            const SizedBox(width: columnGap),
            PerguntaOndeEstaMancha(),
          ],
        ),
      ],
    );
  }
}