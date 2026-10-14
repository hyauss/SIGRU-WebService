import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';

import 'EmergencySection.dart';
import 'SamuPatientExpansionTile.dart';

class DadosSamuSection extends StatelessWidget {
    final NovaEmergenciaModel occurrence;

    const DadosSamuSection({
        super.key,
        required this.occurrence,
    });

    @override
    Widget build(BuildContext context) {
        final pacientes = occurrence.victims ?? [];

        return EmergencySection(
            title: "Dados do SAMU",
            useWrap: false,
            children: pacientes.asMap().entries.map((entry) {
                return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SamuPatientExpansionTile(
                        index: entry.key,
                        patient: entry.value,
                    ),
                );
            }).toList(),
        );
    }
}