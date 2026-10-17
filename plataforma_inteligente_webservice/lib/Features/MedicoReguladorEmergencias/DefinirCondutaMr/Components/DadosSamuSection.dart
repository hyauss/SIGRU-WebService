
import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/PatientModel.dart';

class DadosSamuSection extends StatelessWidget {
    final List<PatientModel> victims;

    const DadosSamuSection({
        super.key,
        required this.victims,
    });

    static const Map<String, String> _bloodTypes = {
        'aPositive': 'A+',
        'aNegative': 'A-',
        'bPositive': 'B+',
        'bNegative': 'B-',
        'abPositive': 'AB+',
        'abNegative': 'AB-',
        'oPositive': 'O+',
        'oNegative': 'O-',
    };

    static const Map<String, String> _biologicalSex = {
        'male': 'Masculino',
        'female': 'Feminino',
    };

    static const Map<String, String> _documentTypes = {
        'cin': 'CIN',
        'rg': 'RG',
        'cpf': 'CPF',
        'passaport': 'Passaporte',
        'jobRecords': 'Carteira de trabalho',
    };

    static const Map<String, String> _ethnicities = {
        'branca': 'Branca',
        'preta': 'Preta',
        'parda': 'Parda',
        'amarela': 'Amarela',
        'indigena': 'Indígena',
    };

    static const Map<String, String> _riskClassifications = {
        'blue': 'Azul',
        'green': 'Verde',
        'yellow': 'Amarela',
        'orange': 'Laranja',
        'red': 'Vermelha',
    };

    static const Map<String, String> _eyeOpening = {
        'espontaneo': '(4) Espontâneo',
        'paraSoar': '(3) Para soar',
        'pressionar': '(2) Pressionar',
        'nenhum': '(1) Nenhum',
        'naoTestavel': '(NT) Não testável',
    };

    static const Map<String, String> _verbalResponse = {
        'oriented': '(5) Orientado',
        'confusedConversation': '(4) Conversa confusa',
        'words': '(3) Palavras',
        'sounds': '(2) Sons',
        'none': '(1) Nenhum',
        'notTestable': '(NT) Não testável',
    };

    static const Map<String, String> _motorResponse = {
        'obeysCommands': '(6) Obedece a comandos',
        'localizing': '(5) Localizando',
        'normalFlexion': '(4) Flexão normal',
        'abnormalFlexion': '(3) Flexão anormal',
        'extension': '(2) Extensão',
        'none': '(1) Nenhum',
        'notTestable': '(NT) Não testável',
    };

    static const Map<String, String> _pupillaryReactivity = {
        'bothReact': '(0) Ambas reagem',
        'oneDoesNotReact': '(1) Uma não reage',
        'noneReact': '(2) Nenhuma reage',
    };

    static const Map<String, String> _pregnant = {
        'yes': 'Sim',
        'maybe': 'Talvez',
        'no': 'Não',
    };

    String _formatValue(dynamic value, [Map<String, String>? options]) {
        if (value == null || value.toString().trim().isEmpty) {
            return 'Não informado';
        }

        if (value is bool) {
            return value ? 'Sim' : 'Não';
        }

        final text = value.toString();

        return options?[text] ?? text;
    }

    String _formatDate(DateTime? value) {
        if (value == null) {
            return 'Não informado';
        }

        final day = value.day.toString().padLeft(2, '0');
        final month = value.month.toString().padLeft(2, '0');

        return '$day/$month/${value.year}';
    }

    Widget _field(
        String label,
        dynamic value, [
        Map<String, String>? options,
    ]) {
        return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    Text(
                        label,
                        style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF000000),
                        ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                        _formatValue(value, options),
                        style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 15,
                        ),
                    ),
                ],
            ),
        );
    }

    Widget _fieldsGrid(List<Widget> fields) {
        return LayoutBuilder(
            builder: (context, constraints) {
                final columns = constraints.maxWidth >= 1100
                    ? 5
                    : constraints.maxWidth >= 800
                        ? 3
                        : constraints.maxWidth >= 500
                            ? 2
                            : 1;

                return GridView.count(
                    crossAxisCount: columns,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 8,
                    childAspectRatio: columns == 5 ? 3.0 : 2.5,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: fields,
                );
            },
        );
    }

    Widget _sectionTitle(String title) {
        return Padding(
            padding: const EdgeInsets.only(
                top: 16,
                bottom: 20,
            ),
            child: Text(
                title,
                style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF000000),
                ),
            ),
        );
    }

    Widget _patientCard(PatientModel patient, int index) {
        final name = patient.name?.trim();

        return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: ExpansionTile(
                key: ValueKey(patient.id),
                tilePadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                ),
                childrenPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: const BorderSide(
                        color: Color(0xFFD0D0D0),
                    ),
                ),
                collapsedShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: const BorderSide(
                        color: Color(0xFFD0D0D0),
                    ),
                ),
                title: Text(
                    name != null && name.isNotEmpty
                        ? name
                        : 'Paciente ${index + 1}',
                    style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                    ),
                ),
                children: [
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                _sectionTitle('Identificação do Paciente'),

                                _fieldsGrid([
                                    _field('Nome', patient.name),
                                    _field('Idade', patient.age),
                                    _field(
                                        'Data de nascimento',
                                        _formatDate(patient.dateOfBirth),
                                    ),
                                    _field(
                                        'Tipo sanguíneo',
                                        patient.bloodType?.name,
                                        _bloodTypes,
                                    ),
                                    _field(
                                        'Sexo biológico',
                                        patient.biologicalSex?.name,
                                        _biologicalSex,
                                    ),
                                    _field(
                                        'Tipo do documento',
                                        patient.documentType?.name,
                                        _documentTypes,
                                    ),
                                    _field(
                                        'Número do documento',
                                        patient.documentNumber,
                                    ),
                                    _field(
                                        'Etnia',
                                        patient.ethnicity?.name,
                                        _ethnicities,
                                    ),
                                ]),

                                _sectionTitle('Contexto da Ocorrência'),
                                
                                _fieldsGrid([
                                    _field(
                                        'Queixa principal',
                                        patient.mainComplaint,
                                    ),
                                    _field(
                                        'Ambiente do evento',
                                        patient.eventSituation,
                                    ),
                                    _field(
                                        'Local onde paciente foi encontrado',
                                        patient.pacientLocWhenFound,
                                    ),
                                    _field(
                                        'Vestes do paciente',
                                        patient.pacientClothesWhenFound,
                                    ),

                                    _sectionTitle(
                                        'Classificação e Gravidade Inicial',
                                    ),

                                    _field(
                                        'Classificação de risco',
                                        patient.riscClassification?.name,
                                        _riskClassifications,
                                    ),
                                    _field(
                                        'Está com hemorragia?',
                                        patient.isBleeding,
                                    ),
                                ]),

                                _sectionTitle(
                                    'Avaliação Neurológica (Glasgow)',
                                ),

                                _fieldsGrid([
                                    _field(
                                        'Abertura ocular (O)',
                                        patient.eyeOpening?.name,
                                        _eyeOpening,
                                    ),
                                    _field(
                                        'Resposta verbal (V)',
                                        patient.verbalResponse?.name,
                                        _verbalResponse,
                                    ),
                                    _field(
                                        'Resposta motora (M)',
                                        patient.motorResponse?.name,
                                        _motorResponse,
                                    ),
                                    _field(
                                        'Reatividade pupilar (P)',
                                        patient.pupillaryReactivity?.name,
                                        _pupillaryReactivity,
                                    ),
                                ]),

                                _sectionTitle('Sinais Vitais'),

                                _fieldsGrid([
                                    _field(
                                        'Pressão arterial (mmHg)',
                                        patient.bloodPressureMmHg,
                                    ),
                                    _field(
                                        'Pressão de pulso (mmHg)',
                                        patient.pulsePressureMmHg,
                                    ),
                                    _field(
                                        'Frequência cardíaca (bpm)',
                                        patient.heartRateBpm,
                                    ),
                                    _field(
                                        'Frequência respiratória (rpm)',
                                        patient.respiratoryRateMrm,
                                    ),
                                    _field(
                                        'Glicemia capilar (mg/dL)',
                                        patient.capillaryBloodGlucoseMgDL,
                                    ),
                                    _field(
                                        'Oximetria de pulso (%)',
                                        patient.pulseOximetryPercent,
                                    ),
                                    _field(
                                        'Temperatura (°C)',
                                        patient.temperatureC,
                                    ),
                                ]),

                                _sectionTitle('Histórico Clínico'),

                                _fieldsGrid([
                                    _field(
                                        'Doenças pré-existentes',
                                        patient.preExistingConditions,
                                    ),
                                    _field(
                                        'Medicamentos usados diariamente',
                                        patient.dailyMedications,
                                    ),
                                    _field(
                                        'Alergias',
                                        patient.allergies,
                                    ),
                                    _field(
                                        'Realiza algum tratamento?',
                                        patient.undergoingTreatment,
                                    ),
                                    _field(
                                        'Horário da última refeição',
                                        patient.lastMealTime,
                                    ),
                                ]),

                                _sectionTitle('Condições Específicas'),

                                _fieldsGrid([
                                    _field(
                                        'Está grávida?',
                                        patient.pregnant?.name,
                                        _pregnant,
                                    ),
                                ]),

                                _sectionTitle('Observações Gerais'),

                                 _fieldsGrid([
                                    _field(
                                        'Outras informações',
                                        patient.otherInformation,
                                    ),
                                 ]),
                            ],
                        ),
                    ),
                ],
            ),
        );
    }

    @override
    Widget build(BuildContext context) {
        if (victims.isEmpty) {
            return const Text(
                'Nenhum paciente cadastrado pela equipe SAMU.',
                style: TextStyle(
                    fontFamily: 'Inter',
                ),
            );
        }

        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
                const Text(
                    'Dados da SAMU',
                    style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                    ),
                ),

                const SizedBox(height: 20),

                ...victims.asMap().entries.map((entry) {
                    return _patientCard(
                        entry.value,
                        entry.key,
                    );
                }),
            ],
        );
    }
}
