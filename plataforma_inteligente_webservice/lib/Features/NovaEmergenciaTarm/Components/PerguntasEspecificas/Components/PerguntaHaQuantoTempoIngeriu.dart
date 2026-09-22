import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/TextField/TextFieldComponent.dart';

class PerguntaHaQuantoTempoIngeriu extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String?>? onChanged;

  const PerguntaHaQuantoTempoIngeriu({
    super.key,
    this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFieldComponent(
            label: 'Há quanto tempo ingeriu?',
            controller: controller,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}