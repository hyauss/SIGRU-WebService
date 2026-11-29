// Mapeamento dos perfis de usuário da Central de Regulação do SAMU / SIGRU
enum UserRoleEnum {
  assistantTechnician, // Técnico Auxiliar / TARM
  medicalRegulator,    // Médico Regulador
  radioOperator,       // Rádio Operador
  firstResponder,      // Socorrista / Equipe de Campo
  unidentified;

  static UserRoleEnum fromString(String value) {
    return UserRoleEnum.values.byName(value);
  }
}