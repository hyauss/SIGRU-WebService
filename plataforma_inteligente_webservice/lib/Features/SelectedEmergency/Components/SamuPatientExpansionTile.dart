import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/PatientModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';

class SamuPatientExpansionTile extends StatelessWidget {
  final PatientModel patient;
  final int index;

  const SamuPatientExpansionTile({
    super.key,
    required this.patient,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final displayName = patient.name?.isNotEmpty == true
        ? patient.name!
        : "Paciente ${index + 1}";

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFD8DADC)),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          iconColor: const Color(0xFF2D2D2D),
          collapsedIconColor: const Color(0xFF2D2D2D),
          title: Text(
            displayName,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xFF2D2D2D),
            ),
          ),
          children: [
            const Divider(color: Color(0xFFE5E7EB), height: 1),
            const SizedBox(height: 16),
            Wrap(
              spacing: 46,
              runSpacing: 20,
              children: [
                optionalField(
                  title: "Nome",
                  value: patient.name,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Idade",
                  value: patient.age != null ? "${patient.age} anos" : null,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Data de nascimento",
                  value: patient.dateOfBirth != null
                      ? "${patient.dateOfBirth!.day.toString().padLeft(2, '0')}/${patient.dateOfBirth!.month.toString().padLeft(2, '0')}/${patient.dateOfBirth!.year}"
                      : null,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Tipo sanguíneo",
                  value: patient.bloodType?.label,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Sexo biológico",
                  value: patient.biologicalSex?.label,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Documento",
                  value: patient.documentNumber != null && patient.documentNumber!.isNotEmpty
                      ? (patient.documentType != null
                          ? "${patient.documentType!.label}: ${patient.documentNumber}"
                          : patient.documentNumber)
                      : null,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Etnia",
                  value: patient.ethnicity?.label,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Classificação de risco",
                  value: patient.riscClassification?.label,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Queixa principal",
                  value: patient.mainComplaint,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Situação do evento",
                  value: patient.eventSituation,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Local onde foi encontrado",
                  value: patient.pacientLocWhenFound,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Vestimentas",
                  value: patient.pacientClothesWhenFound,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Está sangrando?",
                  value: patient.isBleeding != null ? (patient.isBleeding! ? "Sim" : "Não") : null,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Abertura ocular (Glasgow)",
                  value: patient.eyeOpening?.label,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Resposta verbal (Glasgow)",
                  value: patient.verbalResponse?.label,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Resposta motora (Glasgow)",
                  value: patient.motorResponse?.label,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Reatividade pupilar",
                  value: patient.pupillaryReactivity?.label,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Pressão arterial",
                  value: patient.bloodPressureMmHg != null ? "${patient.bloodPressureMmHg} mmHg" : null,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Pressão de pulso",
                  value: patient.pulsePressureMmHg != null ? "${patient.pulsePressureMmHg} mmHg" : null,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Frequência cardíaca",
                  value: patient.heartRateBpm != null ? "${patient.heartRateBpm} bpm" : null,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Frequência respiratória",
                  value: patient.respiratoryRateMrm != null ? "${patient.respiratoryRateMrm} mrm" : null,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Glicemia capilar",
                  value: patient.capillaryBloodGlucoseMgDL != null ? "${patient.capillaryBloodGlucoseMgDL} mg/dL" : null,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Oximetria de pulso",
                  value: patient.pulseOximetryPercent != null ? "${patient.pulseOximetryPercent}%" : null,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Temperatura",
                  value: patient.temperatureC != null ? "${patient.temperatureC} °C" : null,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Condições pré-existentes",
                  value: patient.preExistingConditions,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Medicações diárias",
                  value: patient.dailyMedications,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Alergias",
                  value: patient.allergies,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Em tratamento",
                  value: patient.undergoingTreatment,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Última refeição",
                  value: patient.lastMealTime,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Gestante",
                  value: patient.pregnant?.label,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Necessita de hospital",
                  value: patient.needsHospital ? "Sim" : "Não",
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
                optionalField(
                  title: "Outras informações",
                  value: patient.otherInformation,
                  builder: ({required title, required value}) =>
                      Title2AndSub2Component(title: title, value: value),
                ),
              ].whereType<Widget>().toList(),
            ),
          ],
        ),
      ),
    );
  }
}
