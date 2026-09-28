import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaComoEstaUrina.dart';
import '../Components/PerguntaDorDeBarriga.dart';
import '../Components/PerguntaHouveTraumaLocal.dart';

import '../Components/PerguntaComoEstaMovESensBracos.dart';
import '../Components/PerguntaComoEstaMovESensPernas.dart';

class PerguntasRC15 extends StatelessWidget {
  const PerguntasRC15({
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
            PerguntaComoEstaUrina(),
            const SizedBox(width: columnGap),
            PerguntaDorDeBarriga(),
            const SizedBox(width: columnGap),
            PerguntaHouveTraumaLocal(),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaComoEstaMovESensBracos(),
            const SizedBox(width: columnGap),
            PerguntaComoEstaMovESensPernas(),
          ],
        ),
      ],
    );
  }
}