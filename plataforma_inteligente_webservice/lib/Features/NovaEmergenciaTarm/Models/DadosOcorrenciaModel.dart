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

  static TipoLigacao? fromString(String? value) {
    if (value == null) return null;
    final normalized = value.trim().toLowerCase();
    for (final tipo in TipoLigacao.values) {
      if (tipo.label.toLowerCase() == normalized ||
          tipo.name.toLowerCase() == normalized) {
        return tipo;
      }
    }
    if (normalized.contains('amv') || normalized.contains('imv')) return TipoLigacao.amvImv;
    if (normalized.contains('cobranc')) return TipoLigacao.cobranca;
    if (normalized.contains('desist')) return TipoLigacao.desistencia;
    if (normalized.contains('trote')) return TipoLigacao.trote;
    if (normalized.contains('engano')) return TipoLigacao.engano;
    if (normalized.contains('inform')) return TipoLigacao.informacoes;
    if (normalized.contains('orient')) return TipoLigacao.orientacao;
    return TipoLigacao.atendimento;
  }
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

  static Apelidos? fromString(String? value) {
    if (value == null) return null;
    final normalized = value.trim().toLowerCase();
    for (final a in Apelidos.values) {
      if (a.label.toLowerCase() == normalized ||
          a.name.toLowerCase() == normalized) {
        return a;
      }
    }
    for (final a in Apelidos.values) {
      if (normalized.startsWith('(' + a.name.toLowerCase() + ')') ||
          normalized.startsWith('[' + a.name.toLowerCase() + ']')) {
        return a;
      }
    }
    for (final a in Apelidos.values) {
      if (normalized.contains(a.name.toLowerCase())) {
        return a;
      }
    }
    return Apelidos.rc1;
  }
}

enum StatusEmergencia {
  comTarm('Com o TARM'),
  comMr('Com o MR'),
  aguardandoEmpenho('Aguardando empenho'),
  emAtendimento('Em atendimento'),
  aguardandoFinalizacao('Aguardando finalização'),
  atendimentoRealizado('Atendimento realizado'),
  finalizado('Finalizado'),
  cancelado('Cancelado'),
  mrOrientou('MR orientou'),
  desistencia('Desistência'),
  riscoRelatado('Risco relatado'),
  atendidoPorOutroOrgao('Atendido por outro órgão'),
  abandonoCena('Abandono de cena');

  final String label;

  const StatusEmergencia(this.label);

  static StatusEmergencia? fromString(String? value) {
    if (value == null) return null;
    final normalized = value.trim().toLowerCase();
    for (final status in StatusEmergencia.values) {
      if (status.label.toLowerCase() == normalized ||
          status.name.toLowerCase() == normalized) {
        return status;
      }
    }

    // Mapeamento dos status do Backend (StatusOcorrencia enum)
    switch (value.trim().toUpperCase()) {
      case 'ABERTA':
      case 'EM_TRIAGEM':
        return StatusEmergencia.comTarm;
      case 'EM_REGULACAO':
        return StatusEmergencia.comMr;
      case 'AGUARDANDO_DESPACHO':
        return StatusEmergencia.aguardandoEmpenho;
      case 'EM_ATENDIMENTO':
      case 'EM_TRANSPORTE':
      case 'NO_HOSPITAL':
        return StatusEmergencia.emAtendimento;
      case 'FINALIZADA':
        return StatusEmergencia.finalizado;
      case 'CANCELADA':
        return StatusEmergencia.cancelado;
      case 'MR_ORIENTOU':
        return StatusEmergencia.mrOrientou;
      case 'DESISTENCIA':
        return StatusEmergencia.desistencia;
      case 'RISCO_RELATADO':
        return StatusEmergencia.riscoRelatado;
      case 'ATENDIDO_POR_OUTRO_ORGAO':
        return StatusEmergencia.atendidoPorOutroOrgao;
      case 'AGUARDANDO_FINALIZACAO':
        return StatusEmergencia.aguardandoFinalizacao;
      case 'ABANDONO_CENA':
        return StatusEmergencia.abandonoCena;
      case 'ATENDIMENTO_REALIZADO':
        return StatusEmergencia.atendimentoRealizado;
      default:
        return StatusEmergencia.comTarm;
    }
  }
}

typedef Status = StatusEmergencia;