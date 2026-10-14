import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergencySection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';

class DadosCancelamentoSection extends StatelessWidget {
    final NovaEmergenciaModel occurrence;

    const DadosCancelamentoSection({
        super.key,
        required this.occurrence,
    });

    @override
    Widget build(BuildContext context) {
        return EmergencySection(
            title: 'Dados do cancelamento',
            children: [
                optionalField(
                    title: 'Motivo',
                    value: occurrence.motivoCancelamento,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: 'Explicação',
                    value: occurrence.descricaoCancelamento,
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