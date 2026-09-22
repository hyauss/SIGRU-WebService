import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/TextField/TextFieldComponent.dart';

class PerguntaQuandoComecouFaltaAr extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String?>? onChanged;

  const PerguntaQuandoComecouFaltaAr({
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
            label: 'Quando começou a falta de ar?',
            controller: controller,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}