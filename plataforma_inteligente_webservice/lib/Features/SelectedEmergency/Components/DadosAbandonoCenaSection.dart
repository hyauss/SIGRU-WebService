
import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergencySection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';

class DadosAbandonoCenaSection extends StatelessWidget {
  final NovaEmergenciaModel occurrence;

  const DadosAbandonoCenaSection({
    super.key,
    required this.occurrence,
  });

  @override
  Widget build(BuildContext context) {
    return EmergencySection(
      title: 'Dados do abandono de cena',
      children: [
        optionalField(
          title: 'Explicação',
          value: occurrence.motivoAbandonoCena,
          builder: ({required title, required value}) =>
              Title2AndSub2Component(
                title: title,
                value: value,
              ),
        ),
      ].whereType<Widget>().toList(),
    );
  }
}
