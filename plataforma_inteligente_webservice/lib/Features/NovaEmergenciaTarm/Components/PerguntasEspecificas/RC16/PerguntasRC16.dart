import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoComecouDor.dart';
import '../Components/PerguntaCorPeleTesticulos.dart';
import '../Components/PerguntaTemColica.dart';

class PerguntasRC16 extends StatelessWidget {
  const PerguntasRC16({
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
            PerguntaCorPeleTesticulos(),
            const SizedBox(width: columnGap),
            PerguntaTemColica(),
          ],
        ),
      ],
    );
  }
}