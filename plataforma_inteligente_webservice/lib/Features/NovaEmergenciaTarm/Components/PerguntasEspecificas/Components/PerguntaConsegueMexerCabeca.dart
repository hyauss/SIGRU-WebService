import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/RadioField/RadioFieldComponent.dart';

class PerguntaConsegueMexerCabeca extends StatelessWidget { 
  final String? value;
  final ValueChanged<String?>? onChanged;

  const PerguntaConsegueMexerCabeca({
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
            label: 'Consegue mexer a cabeça?',
            items: const [
              RadioFieldItem(value: 'sim', label: 'Sim'),
              RadioFieldItem(value: 'nao', label: 'Não'),
            ],
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}