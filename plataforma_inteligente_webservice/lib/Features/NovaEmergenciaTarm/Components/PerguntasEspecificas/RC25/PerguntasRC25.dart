import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoComecou.dart';
import '../Components/PerguntaComoEstaEnxergando.dart';
import '../Components/PerguntaHouveTraumaOlho.dart';

class PerguntasRC25 extends StatelessWidget {
  const PerguntasRC25({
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
            PerguntaQuandoComecou(),
            const SizedBox(width: columnGap),
            PerguntaComoEstaEnxergando(),
            const SizedBox(width: columnGap),
            PerguntaHouveTraumaOlho(),
          ],
        ),
      ],
    );
  }
}