import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/DadosOcorrenciaModel.dart';

class NovaEmergenciaTarmViewModel extends ChangeNotifier {
  TipoLigacao? tipoLigacao;
  bool? estaSangrando;
  Apelidos? apelido;
  bool forteValenciaSocial = false;
  bool etiologiaPotencialmenteGrave = false;
  bool semiologiaPotencialmenteGrave = false;

  bool get isAmvImv => tipoLigacao == 'AMV / IMV';

  bool get isAtendimento => tipoLigacao == 'Atendimento';

  bool get mostrarDadosCompletosOcorrencia =>
      isAmvImv || isAtendimento;

  bool get mostrarDadosPaciente =>
      isAtendimento;

  bool get mostrarQuantoOndeSangrando =>
      isAtendimento && estaSangrando == true;

  bool get mostrarPerguntasEspecificas =>
      isAmvImv || isAtendimento;

  bool get tresSDetectado =>
    forteValenciaSocial ||
    etiologiaPotencialmenteGrave ||
    semiologiaPotencialmenteGrave;

  void alterarTipoLigacao(TipoLigacao? valor) {
    tipoLigacao = valor;
    notifyListeners();
  }

  void alterar3S(int index) {
    switch (index) {
      case 0:
        forteValenciaSocial = !forteValenciaSocial;
        break;

      case 1:
        etiologiaPotencialmenteGrave =
            !etiologiaPotencialmenteGrave;
        break;

      case 2:
        semiologiaPotencialmenteGrave =
            !semiologiaPotencialmenteGrave;
        break;
    }

    notifyListeners();
  }
  void alterarApelido(Apelidos? valor) {
    apelido = valor;
    notifyListeners();
  }
}