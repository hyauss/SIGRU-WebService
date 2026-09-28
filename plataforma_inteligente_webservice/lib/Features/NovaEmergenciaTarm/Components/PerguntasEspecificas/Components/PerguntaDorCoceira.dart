import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/CheckboxField/CheckboxFieldComponent.dart';

class PerguntaDorCoceira extends StatelessWidget {
  final List<bool>? values;
  final ValueChanged<int>? onChanged;

  const PerguntaDorCoceira({
    super.key,
    this.values,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: CheckboxFieldComponent(
        label: 'Dor ou coceira?',
        items: const [
          CheckboxFieldItem(label: 'Coceira'),
          CheckboxFieldItem(label: 'Dor'),
          CheckboxFieldItem(label: 'Nenhum'),
        ],
        values: values ?? [false, false, false],
        direction: Axis.horizontal,
        onChanged: onChanged,
      ),
    );
  }
}