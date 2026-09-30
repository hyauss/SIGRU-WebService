import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';

class NovaEmergenciaTarmViewModel extends ChangeNotifier {
  
  //Emergencia? emergenciaSelecionada;
  
  // Dados da ocorrência
  TipoLigacao? tipoLigacao;
  Apelidos? apelido;
  bool forteValenciaSocial = false;
  bool etiologiaPotencialmenteGrave = false;
  bool semiologiaPotencialmenteGrave = false;

  // Dados do paciente
  String? falaDoPaciente;
  String? consegueFalar;
  String? mexeOsBracos;
  String? mexeAsPernas;
  String? respiracaoPaciente;
  String? estaComFaltaDeAr;
  String? corPeleNormal;
  String? peleQuenteOuFria;
  String? estaSangrando;
  String? quantoOndeSangrando;
  String? queixasAdicionais;

  // Perguntas específicas
  final Map<String, dynamic> respostasEspecificas = {};

  void alterarRespostaEspecifica(String pergunta, dynamic valor,) {
    respostasEspecificas[pergunta] = valor;
    notifyListeners();
  }

  dynamic obterRespostaEspecifica(String pergunta) {
    return respostasEspecificas[pergunta];
  }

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
      isAtendimento && estaSangrando == 'sim';

  bool get mostrarPerguntasEspecificas =>
      isAmvImv || isAtendimento;

  bool get tresSDetectado =>
      forteValenciaSocial ||
      etiologiaPotencialmenteGrave ||
      semiologiaPotencialmenteGrave;

  /* bool get mostrarRespostaAnterior =>
    tipoLigacao == TipoLigacao.cobranca &&
    emergenciaSelecionada != null; */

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

  void alterarComoEstaFala(String? valor) {
    falaDoPaciente = valor;
    notifyListeners();
  }

  void alterarRespiracaoPaciente(String? valor) {
    respiracaoPaciente = valor;
    notifyListeners();
  }

  void alterarEstaSangrando(String? valor) {
    estaSangrando = valor;
    notifyListeners();
  }

  bool get mostrarQuantoEOndeSangrando =>
      estaSangrando == 'sim';

  void alterarQuantoEOndeSangrando(String? valor) {
    quantoOndeSangrando = valor;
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

  void alterarCorPeleNormal(String? valor) {
    corPeleNormal = valor;
    notifyListeners();
  }

  void alterarPeleQuenteOuFria(String? valor) {
    peleQuenteOuFria = valor;
    notifyListeners();
  }

  void alterarQueixasAdicionais(String? valor) {
    queixasAdicionais = valor;
    notifyListeners();
  }

  // REGRA PARA EXIBIR PERGUNTA DE TOMANDO OS REMÉDIOS RC7 ------------------------------
  void alterarEEpileptico(String? valor){
    respostasEspecificas['epileptico'] = valor;

    if (valor != 'sim') {
      respostasEspecificas.remove('estaTomandoOsRemedios');
    }

    notifyListeners();
  }

  bool get mostrarEstaTomandoOsRemedios =>
      respostasEspecificas['epileptico'] == 'sim';

  // REGRA PARA EXIBIR BATEU CABEÇA ANTES OU DEPOIS DA CONVULSÃO ------------------------
  void alterarBateuACabeca(String? valor) {
    respostasEspecificas['bateuACabeca'] = valor;

    if (valor != 'sim') {
      respostasEspecificas.remove('bateuAntesOuDepoisDaConvulsao');
    }

    notifyListeners();
  }

  bool get mostrarBateuAntesOuDepoisDaConvulsao =>
      respostasEspecificas['bateuACabeca'] == 'sim';

  // REGRA PARA EXIBIR HOUVE MELHORA COM REMÉDIO RC3 ------------------------------------
  void alterarUsoMedicacaoFaltaDeAr(String? valor) {
    respostasEspecificas['jaFezUsoMedicacaoFaltaDeAr'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('houveMelhoraComRemedio');
    }

    notifyListeners();
  }

  bool get mostrarHouveMelhoraRemedio =>
      respostasEspecificas['jaFezUsoMedicacaoFaltaDeAr'] == 'sim';

  // REGRA PARA EXIBIR QUAL DOENÇA RC9 --------------------------------------------------
   void alterarTemDoencaMental(String? valor) {
    respostasEspecificas['temDoencaMental'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('qualDoenca');
    }

    notifyListeners();
  }

  bool get mostrarQualDoenca =>
      respostasEspecificas['temDoencaMental'] == 'sim';

  // REGRA PARA EXIBIR QUE DOR ESTÁ SENTINDO RC11 ---------------------------------------
  void alterarSenteAlgumaDor(String? valor) {
    respostasEspecificas['senteAlgumaDor'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('queDorEstaSentindo');
    }

    notifyListeners();
  }

  bool get mostrarQueDorEstaSentindo =>
      respostasEspecificas['senteAlgumaDor'] == 'sim';

  // REGRA PARA EXIBIR QUAL TEMPO DE GRAVIDEZ RC13
  void alterarEstaGestante(String? valor) {
    respostasEspecificas['estaGestante'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('tempoDeGravidez');
    }

    notifyListeners();
  }

  bool get mostrarEstaGestante =>
      respostasEspecificas['estaGestante'] == 'sim';

  // CONTROLLERS
  final TextEditingController fazAlgumTratamentoController = TextEditingController();
  final TextEditingController houveMelhoraRemedioController = TextEditingController();
  final TextEditingController houveTraumaController = TextEditingController();
  final TextEditingController perdeuOsSentidosController = TextEditingController();
  final TextEditingController quandoComecouADorController = TextEditingController();
  final TextEditingController quantasVezesController = TextEditingController();
  final TextEditingController quantoTempoFazController = TextEditingController();
  final TextEditingController queDorEstaSentindoController = TextEditingController();
  final TextEditingController tempoDeGravidezController = TextEditingController();
  final TextEditingController tentouOuFalandoSeMatarController = TextEditingController();
  final TextEditingController teveAlgumDesmaioController = TextEditingController();
  final TextEditingController teveQuantasVezesController = TextEditingController();
}