import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergencySection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';

class PerguntasEspecificasSection extends StatelessWidget {
    final NovaEmergenciaModel occurrence;

    const PerguntasEspecificasSection({
        super.key,
        required this.occurrence,
    });

    @override
    Widget build(BuildContext context) {
        final perguntas = occurrence.perguntasEspecificas?.toMap() ?? {};

        return EmergencySection(
            title: "Perguntas específicas",
            columns: 4,
            children: perguntas.entries
                .map(
                    (pergunta) => optionalField(
                        title: pergunta.key,
                        value: pergunta.value?.toString(),
                        builder: ({required title, required value}) =>
                            Title2AndSub2Component(
                                title: title,
                                value: value,
                            ),
                    ),
                )
                .whereType<Widget>()
                .toList(),
        );
    }
}