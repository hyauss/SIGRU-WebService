import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoComecouFaltaAr.dart';
import '../Components/PerguntaPerdeuSentidos.dart';

class PerguntasRP1 extends StatelessWidget {
  const PerguntasRP1({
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
            PerguntaQuandoComecouFaltaAr(),
            const SizedBox(width: columnGap),
            PerguntaPerdeuSentidos(),
          ],
        ),
      ],
    );
  }
}