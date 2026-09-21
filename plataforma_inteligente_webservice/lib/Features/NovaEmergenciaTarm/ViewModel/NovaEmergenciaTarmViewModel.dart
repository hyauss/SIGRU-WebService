import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Model/DadosOcorrenciaModel.dart';

class NovaEmergenciaTarmViewModel extends ChangeNotifier {
  TipoLigacao? tipoLigacao;
  bool? estaSangrando;
  String? apelido;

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

  void alterarTipoLigacao(TipoLigacao? valor) {
    tipoLigacao = valor;
    notifyListeners();
  }
}