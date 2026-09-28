import 'package:flutter/material.dart';

import '../Components/PerguntaQuandoComecou.dart';

class PerguntasRC23 extends StatelessWidget {
  const PerguntasRC23({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PerguntaQuandoComecou(),
          ],
        ),
      ],
    );
  }
}