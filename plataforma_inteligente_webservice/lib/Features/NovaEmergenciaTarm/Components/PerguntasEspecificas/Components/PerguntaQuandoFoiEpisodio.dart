import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/TextField/TextFieldComponent.dart';

class PerguntaQuandoFoiEpisodio extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String?>? onChanged;

  const PerguntaQuandoFoiEpisodio({
    super.key,
    this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFieldComponent(
            label: 'Quando foi o episódio?',
            controller: controller,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}