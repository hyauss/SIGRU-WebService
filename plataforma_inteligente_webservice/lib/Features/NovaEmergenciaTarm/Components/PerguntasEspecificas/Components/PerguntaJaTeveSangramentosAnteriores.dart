import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/TextField/TextFieldComponent.dart';

class PerguntaJaTeveSangramentosAnteriores extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String?>? onChanged;

  const PerguntaJaTeveSangramentosAnteriores({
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
            label: 'Já teve sangramentos anteriores?',
            controller: controller,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}