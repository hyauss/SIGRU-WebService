import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';

class NovaEmergenciaTarmViewModel extends ChangeNotifier {
  // Dados da ocorrência
  TipoLigacao? tipoLigacao;
  Apelidos? apelido;
  bool forteValenciaSocial = false;
  bool etiologiaPotencialmenteGrave = false;
  bool semiologiaPotencialmenteGrave = false;

  // Dados do paciente
  String? consegueFalar;
  String? mexeOsBracos;
  String? mexeAsPernas;
  String? estaComFaltaDeAr;
  String? peleQuenteOuFria;
  String? estaSangrando;

  // Validações
  bool get isAmvImv =>
      tipoLigacao == TipoLigacao.amvImv;

  bool get isAtendimento =>
      tipoLigacao == TipoLigacao.atendimento;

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

  // Funções para alteração do valor
  void alterarTipoLigacao(TipoLigacao? valor) {
    tipoLigacao = valor;
    notifyListeners();
  }

  void alterarApelido(Apelidos? valor) {
    apelido = valor;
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

  void alterarEstaSangrando(String? valor) {
    estaSangrando = valor;
    notifyListeners();
  }

  void alterarConsegueFalar(String? valor) {
    consegueFalar = valor;
    notifyListeners();
  }

  void alterarMexeOsBracos(String? valor) {
    mexeOsBracos = valor;
    notifyListeners();
  }

  void alterarMexeAsPernas(String? valor) {
    mexeAsPernas = valor;
    notifyListeners();
  }

  void alterarEstaComFaltaDeAr(String? valor) {
    estaComFaltaDeAr = valor;
    notifyListeners();
  }

  void alterarPeleQuenteOuFria(String? valor) {
    peleQuenteOuFria = valor;
    notifyListeners();
  }
}