
import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergencySection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';

class DadosAtendimentoSection extends StatelessWidget {
  final NovaEmergenciaModel occurrence;

  const DadosAtendimentoSection({
    super.key,
    required this.occurrence,
  });

  @override
  Widget build(BuildContext context) {
    return EmergencySection(
      title: 'Dados do atendimento',
      children: [
        optionalField(
          title: 'Atendido por',
          value: occurrence.orgaoAcionado,
          builder: ({required title, required value}) =>
              Title2AndSub2Component(
                title: title,
                value: value,
              ),
        ),
        optionalField(
          title: 'Relato do risco',
          value: occurrence.motivoIncapacidade,
          builder: ({required title, required value}) =>
              Title2AndSub2Component(
                title: title,
                value: value,
              ),
        ),
        optionalField(
          title: 'Resposta do órgão que atendeu a ocorrência',
          value: occurrence.retornoOrgao,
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
