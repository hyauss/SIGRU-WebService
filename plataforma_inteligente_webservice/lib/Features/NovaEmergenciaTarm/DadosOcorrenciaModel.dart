enum TipoLigacao {
  atendimento('ATENDIMENTO'),
  cobranca('COBRANÇA'),
  desistencia('DESISTÊNCIA'),
  trote('TROTE'),
  engano('ENGANO'),
  informacoes('INFORMAÇÕES'),
  orientacao('ORIENTAÇÃO');

  final String label;

  const TipoLigacao(this.label);
}