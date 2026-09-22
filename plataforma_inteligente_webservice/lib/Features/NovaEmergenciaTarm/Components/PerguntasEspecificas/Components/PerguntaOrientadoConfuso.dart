import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/RadioField/RadioFieldComponent.dart';

class PerguntaOrientadoConfuso extends StatelessWidget { 
  final String? value;
  final ValueChanged<String?>? onChanged;

  const PerguntaOrientadoConfuso({
    super.key,
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RadioFieldComponent<String>(
            label: 'Orientado ou confuso?',
            items: const [
              RadioFieldItem(value: 'orientado', label: 'Orientado'),
              RadioFieldItem(value: 'confuso', label: 'Confuso'),
            ],
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}