import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergencySection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';

class DadosHospitalSection extends StatelessWidget {
    final NovaEmergenciaModel occurrence;

    const DadosHospitalSection({
        super.key,
        required this.occurrence,
    });

    @override
    Widget build(BuildContext context) {
        return EmergencySection(
            title: "Dados do hospital",
            columns: 4,
            children: [
                optionalField(
                    title: "Nome do hospital",
                    value: occurrence.hospitalEncaminhado,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Endereço do hospital",
                    value: occurrence.localizacaoHospital,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Horário da passagem do caso",
                    value: occurrence.horarioPassagemCaso != null
                        ? formatarData(occurrence.horarioPassagemCaso!)
                        : null,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
            ].whereType<Widget>().toList(),
        );
    }

    String formatarData(DateTime data) {
        final dia = data.day.toString().padLeft(2, '0');
        final mes = data.month.toString().padLeft(2, '0');
        final hora = data.hour.toString().padLeft(2, '0');
        final minuto = data.minute.toString().padLeft(2, '0');

        return '$dia/$mes/${data.year} às $hora:$minuto';
    }
}