enum TipoLigacao {
  atendimento('ATENDIMENTO'),
  amvImv('AMV / IMV'),
  cobranca('COBRANÇA'),
  desistencia('DESISTÊNCIA'),
  trote('TROTE'),
  engano('ENGANO'),
  informacoes('INFORMAÇÕES'),
  orientacao('ORIENTAÇÃO');

  final String label;

  const TipoLigacao(this.label);
}

enum Apelidos {
  rc1('(RC1) AVC - Acidente Vascular Cerebral'),
  rc2('(RC2) Alergia'),
  rc3('(RC3) Asma'),
  rt1('(RT1) Afogamento'),
  rc4('(RC4) Agitação e situação de violência'),
  rt2('(RT2) Agressão física'),
  rc5('(RC5) Autoagressão e tentativa de suicídio'),
  rc6('(RC6) Cefaleia'),
  rc7('(RC7) Convulsão'),
  rc8('(RC8) Corpo estranho'),
  rc9('(RC9) Crise em saúde mental'),
  rt3('(RT3) Desastre ou IMV'),
  rc10('(RC10) Diabetes'),
  rc11('(RC11) Diarreia e/ou vômitos'),
  rc12('(RC12) Dispineia em adulto'),
  rp1('(RP1) Dispineia em criança'),
  rc13('(RC13) Dor abdominal em adulto'),
  rp2('(RP2) Dor abdominal em criança'),
  rc14('(RC14) Dor cervical'),
  rc15('(RC15) Dor lombar'),
  rc16('(RC16) Dor testicular'),
  rc17('(RC17) Dor torácica'),
  rt4('(RT4) Ferimentos pérfuro-penetrantes'),
  ro2('(RO2) Gestante em trabalho de parto'),
  rc18('(RC18) Hemorragia digestiva'),
  rc19('(RC19) Intoxicação ou abstinência alcoólica'),
  rc20('(RC20) Mal súbito no adulto'),
  rm9('(RM9) Maus tratos'),
  rc21('(RC21) Mordeduras e picadas'),
  rt5('(RT5) Overdose e envenenamento'),
  rc22('(RC22) Palpitação'),
  rm7('(RM7) PCR'),
  rt8('(RT8) Politraumatismo'),
  rc23('(RC23) Problemas odontológicos'),
  rc24('(RC24) Problemas em extremidades'),
  rc25('(RC25) Problemas em olhos'),
  rt6('(RT6) Queda'),
  rt7('(RT7) Queimaduras e choque elétrico'),
  rm8('(RM8) Remoção'),
  ro1('(RO1) Sangramento vaginal'),
  rt9('(RT9) Trauma cranioencefálico'),
  rt10('(RT10) Trauma toracoabdominal');
  
  final String label;

  const Apelidos(this.label);
}

enum StatusEmergencia {
  comTarm('Com o TARM'),
  comMr('Com o MR'),
  aguardandoEmpenho('Aguardando empenho'),
  emAtendimento('Em atendimento'),
  finalizado('Finalizado'),
  cancelado('Cancelado');

  final String label;

  const StatusEmergencia(this.label);

  static StatusEmergencia? fromString(String? value) {
    if (value == null) return null;
    for (final status in StatusEmergencia.values) {
      if (status.label.toLowerCase() == value.toLowerCase() ||
          status.name.toLowerCase() == value.toLowerCase()) {
        return status;
      }
    }
    return null;
  }
}

typedef Status = StatusEmergencia;