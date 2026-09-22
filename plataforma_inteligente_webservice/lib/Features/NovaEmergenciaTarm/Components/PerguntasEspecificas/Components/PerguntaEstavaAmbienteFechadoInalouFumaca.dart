import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/TextField/TextFieldComponent.dart';

class PerguntaEstavaAmbienteFechadoInalouFumaca extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String?>? onChanged;

  const PerguntaEstavaAmbienteFechadoInalouFumaca({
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
            label: 'Estava em ambiente fechado ou inalou fumaça?',
            controller: controller,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}