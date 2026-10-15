import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/RadioField/RadioFieldComponent.dart';

class PerguntaBateuAntesDepoisConvulsao extends StatelessWidget { 
  final String? value;
  final ValueChanged<String?>? onChanged;

  const PerguntaBateuAntesDepoisConvulsao({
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
            label: 'Bateu antes ou depois da convulsão?',
            items: const [
              RadioFieldItem(value: 'antes', label: 'Antes'),
              RadioFieldItem(value: 'depois', label: 'Depois'),
            ],
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}