import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergencySection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Components/PerguntasEspecificas/PerguntasEspecificasLabels.dart';

class PerguntasEspecificasSection extends StatelessWidget {
    final NovaEmergenciaModel occurrence;

    const PerguntasEspecificasSection({
        super.key,
        required this.occurrence,
    });

    String? formatarResposta(dynamic valor) {
        if (valor == null) return null;

        if (valor is bool) {
            return valor ? 'Sim' : 'Não';
        }

        switch (valor.toString().toLowerCase()) {
            case 'true':
            case 'sim':
                return 'Sim';
            case 'false':
            case 'nao':
            case 'não':
                return 'Não';
            case 'naosei':
                return 'Não sei';
            case 'temsinais':
                return 'Tem sinais';
            default:
                return valor.toString();
        }
    }

    @override
    Widget build(BuildContext context) {
        final perguntas = occurrence.perguntasEspecificas?.toMap() ?? {};

        return EmergencySection(
            title: "Perguntas específicas",
            columns: 4,
            children: perguntas.entries
                .map(
                    (pergunta) => optionalField(
                        title: perguntasEspecificasLabels[pergunta.key] ?? pergunta.key,
                        value: formatarResposta(pergunta.value),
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