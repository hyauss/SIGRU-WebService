enum BloodType {
  aPositive("A+"),
  aNegative("A-"),
  bPositive("B+"),
  bNegative("B-"),
  abPositive("AB+"),
  abNegative("AB-"),
  oPositive("O+"),
  oNegative("O-");

  final String label;

  const BloodType(this.label);
}

enum BiologicalSex {
  male("Masculino"),
  female("Feminino");

  final String label;

  const BiologicalSex(this.label);
}

enum DocumentType {
  cin("CIN"),
  rg("RG"),
  cpf("CPF"),
  passaport("Passaporte"),
  jobRecords("Carteira de trabalho");

  final String label;

  const DocumentType(this.label);
}

enum Ethnicity {
  branca("Branca"),
  preta("Preta"),
  parda("Parda"),
  amarela("Amarela"),
  indigena("Indígena");

  final String label;

  const Ethnicity(this.label);
}

enum RiscClassification {
  blue("Azul"),
  green("Verde"),
  yellow("Amarela"),
  orange("Laranja"),
  red("Vermelha");

  final String label;

  const RiscClassification(this.label);
}

enum EyeOpening {
  espontaneo("(4) Espontâneo"),
  paraSoar("(3) Para soar"),
  pressionar("(2) Pressionar"),
  nenhum("(1) Nenhum"),
  naoTestavel("(NT) Não testável");

  final String label;

  const EyeOpening(this.label);
}

enum VerbalResponse {
  oriented("(5) Orientado"),
  confusedConversation("(4) Conversa confusa"),
  words("(3) Palavras"),
  sounds("(2) Sons"),
  none("(1) Nenhum"),
  notTestable("(NT) Não testável");

  final String label;

  const VerbalResponse(this.label);
}

enum MotorResponse {
  obeysCommands("(6) Obedece a comandos"),
  localizing("(5) Localizando"),
  normalFlexion("(4) Flexão normal"),
  abnormalFlexion("(3) Flexão anormal"),
  extension("(2) Extensão"),
  none("(1) Nenhum"),
  notTestable("(NT) Não testável");

  final String label;

  const MotorResponse(this.label);
}

enum PupillaryReactivity {
  bothReact("(0) Ambas reagem"),
  oneDoesNotReact("(1) Uma não reage"),
  noneReact("(2) Nenhuma reage");

  final String label;

  const PupillaryReactivity(this.label);
}

enum Pregnant {
  yes("Sim"),
  maybe("Talvez"),
  no("Não");

  final String label;

  const Pregnant(this.label);
}

class PatientModel {
  String id;
  String? name;
  int? age;
  DateTime? dateOfBirth;
  BloodType? bloodType;
  BiologicalSex? biologicalSex;
  DocumentType? documentType;
  String? documentNumber;
  Ethnicity? ethnicity;
  String? mainComplaint;
  String? eventSituation;
  String? pacientLocWhenFound;
  String? pacientClothesWhenFound;
  RiscClassification? riscClassification;
  bool? isBleeding;
  EyeOpening? eyeOpening;
  VerbalResponse? verbalResponse;
  MotorResponse? motorResponse;
  PupillaryReactivity? pupillaryReactivity;
  int? bloodPressureMmHg;
  int? pulsePressureMmHg;
  int? heartRateBpm;
  int? respiratoryRateMrm;
  int? capillaryBloodGlucoseMgDL;
  int? pulseOximetryPercent;
  num? temperatureC;
  String? preExistingConditions;
  String? dailyMedications;
  String? allergies;
  String? undergoingTreatment;
  String? lastMealTime;
  Pregnant? pregnant;
  String? otherInformation;
  bool needsHospital = false;

  PatientModel({
    required this.id,
    this.name,
    this.age,
    this.dateOfBirth,
    this.bloodType,
    this.biologicalSex,
    this.documentType,
    this.documentNumber,
    this.ethnicity,
    this.mainComplaint,
    this.eventSituation,
    this.pacientLocWhenFound,
    this.pacientClothesWhenFound,
    this.riscClassification,
    this.isBleeding,
    this.eyeOpening,
    this.verbalResponse,
    this.motorResponse,
    this.pupillaryReactivity,
    this.bloodPressureMmHg,
    this.pulsePressureMmHg,
    this.heartRateBpm,
    this.respiratoryRateMrm,
    this.capillaryBloodGlucoseMgDL,
    this.pulseOximetryPercent,
    this.temperatureC,
    this.preExistingConditions,
    this.dailyMedications,
    this.allergies,
    this.undergoingTreatment,
    this.lastMealTime,
    this.pregnant,
    this.otherInformation,
    this.needsHospital = false,
  });

  static T? _parseEnum<T extends Enum>(List<T> values, dynamic raw) {
    if (raw == null) return null;
    final str = raw.toString().trim();
    if (str.isEmpty) return null;
    return values.asNameMap()[str] ??
        values.where((e) => e.name.toLowerCase() == str.toLowerCase()).firstOrNull;
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.round();
    final str = value.toString().trim().replaceAll(',', '.');
    return num.tryParse(str)?.round();
  }

  static num? _parseNum(dynamic value) {
    if (value == null) return null;
    if (value is num) return value;
    final str = value.toString().trim().replaceAll(',', '.');
    return num.tryParse(str);
  }

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString(),
      age: _parseInt(json['age']),
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.tryParse(json['dateOfBirth'].toString())
          : null,
      bloodType: _parseEnum(BloodType.values, json['bloodType']),
      biologicalSex: _parseEnum(BiologicalSex.values, json['biologicalSex']),
      documentType: _parseEnum(DocumentType.values, json['documentType']),
      documentNumber: json['documentNumber']?.toString(),
      ethnicity: _parseEnum(Ethnicity.values, json['ethnicity']),
      mainComplaint: json['mainComplaint']?.toString(),
      eventSituation: json['eventSituation']?.toString(),
      pacientLocWhenFound: json['pacientLocWhenFound']?.toString(),
      pacientClothesWhenFound: json['pacientClothesWhenFound']?.toString(),
      riscClassification:
          _parseEnum(RiscClassification.values, json['riscClassification']),
      isBleeding: json['isBleeding'] is bool
          ? json['isBleeding'] as bool
          : (json['isBleeding'] != null
              ? json['isBleeding'].toString().toLowerCase() == 'true' ||
                  json['isBleeding'].toString().toLowerCase() == 'sim'
              : null),
      eyeOpening: _parseEnum(EyeOpening.values, json['eyeOpening']),
      verbalResponse: _parseEnum(VerbalResponse.values, json['verbalResponse']),
      motorResponse: _parseEnum(MotorResponse.values, json['motorResponse']),
      pupillaryReactivity:
          _parseEnum(PupillaryReactivity.values, json['pupillaryReactivity']),
      bloodPressureMmHg: _parseInt(json['bloodPressureMmHg']),
      pulsePressureMmHg: _parseInt(json['pulsePressureMmHg']),
      heartRateBpm: _parseInt(json['heartRateBpm']),
      respiratoryRateMrm: _parseInt(json['respiratoryRateMrm']),
      capillaryBloodGlucoseMgDL: _parseInt(json['capillaryBloodGlucoseMgDL']),
      pulseOximetryPercent: _parseInt(json['pulseOximetryPercent']),
      temperatureC: _parseNum(json['temperatureC']),
      preExistingConditions: json['preExistingConditions']?.toString(),
      dailyMedications: json['dailyMedications']?.toString(),
      allergies: json['allergies']?.toString(),
      undergoingTreatment: json['undergoingTreatment']?.toString(),
      lastMealTime: json['lastMealTime']?.toString(),
      pregnant: _parseEnum(Pregnant.values, json['pregnant']),
      otherInformation: json['otherInformation']?.toString(),
      needsHospital: json['needsHospital'] == true ||
          json['needsHospital']?.toString().toLowerCase() == 'true',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'bloodType': bloodType?.name,
      'biologicalSex': biologicalSex?.name,
      'documentType': documentType?.name,
      'documentNumber': documentNumber,
      'ethnicity': ethnicity?.name,
      'mainComplaint': mainComplaint,
      'eventSituation': eventSituation,
      'pacientLocWhenFound': pacientLocWhenFound,
      'pacientClothesWhenFound': pacientClothesWhenFound,
      'riscClassification': riscClassification?.name,
      'isBleeding': isBleeding,
      'eyeOpening': eyeOpening?.name,
      'verbalResponse': verbalResponse?.name,
      'motorResponse': motorResponse?.name,
      'pupillaryReactivity': pupillaryReactivity?.name,
      'bloodPressureMmHg': bloodPressureMmHg,
      'pulsePressureMmHg': pulsePressureMmHg,
      'heartRateBpm': heartRateBpm,
      'respiratoryRateMrm': respiratoryRateMrm,
      'capillaryBloodGlucoseMgDL': capillaryBloodGlucoseMgDL,
      'pulseOximetryPercent': pulseOximetryPercent,
      'temperatureC': temperatureC,
      'preExistingConditions': preExistingConditions,
      'dailyMedications': dailyMedications,
      'allergies': allergies,
      'undergoingTreatment': undergoingTreatment,
      'lastMealTime': lastMealTime,
      'pregnant': pregnant?.name,
      'otherInformation': otherInformation,
      'needsHospital': needsHospital,
    };
  }
}
