import 'package:flutter/material.dart';

import '../Components/PerguntaTeveAlgumDesmaio.dart';
import '../Components/PerguntaOrientadoConfuso.dart';
import '../Components/PerguntaConvulsionou.dart';

class PerguntasRC10 extends StatelessWidget {
  const PerguntasRC10({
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
            PerguntaOrientadoConfuso(),
            const SizedBox(width: columnGap),
            PerguntaConvulsionou(),
          ],
        ),
      ],
    );
  }
}