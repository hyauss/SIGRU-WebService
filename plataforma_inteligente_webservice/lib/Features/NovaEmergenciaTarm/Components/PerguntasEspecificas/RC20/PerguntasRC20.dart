import 'package:flutter/material.dart';

import '../Components/PerguntaTeveAbaloEmocional.dart';
import '../Components/PerguntaUsouAlcool.dart';
import '../Components/PerguntaConvulsionou.dart';

class PerguntasRC20 extends StatelessWidget {
  const PerguntasRC20({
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
            PerguntaTeveAbaloEmocional(),
            const SizedBox(width: columnGap),
            PerguntaUsouAlcool(),
            const SizedBox(width: columnGap),
            PerguntaConvulsionou(),
          ],
        ),
      ],
    );
  }
}