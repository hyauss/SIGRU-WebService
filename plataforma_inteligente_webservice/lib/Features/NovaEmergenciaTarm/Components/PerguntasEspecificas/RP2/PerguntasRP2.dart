import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaFezesVomitoComSangue.dart';
import '../Components/PerguntaEstaComFebre.dart';

class PerguntasRP2 extends StatelessWidget {
  const PerguntasRP2({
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
            PerguntaFezesVomitoComSangue(),
            const SizedBox(width: columnGap),
            PerguntaEstaComFebre(),
          ],
        ),
      ],
    );
  }
}