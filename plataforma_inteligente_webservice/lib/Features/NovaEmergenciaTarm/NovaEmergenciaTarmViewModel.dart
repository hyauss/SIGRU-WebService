import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import 'Models/EmergenciaModel.dart';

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

  bool get isCobranca =>
      tipoLigacao == TipoLigacao.cobranca;

  bool get mostrarDadosCompletosOcorrencia =>
      isAmvImv || isAtendimento;

  bool get mostrarQuantoOndeSangrando =>
      isAtendimento && estaSangrando == 'sim';

  bool get mostrarPerguntasEspecificas =>
      isAmvImv || isAtendimento;

  bool get tresSDetectado =>
      forteValenciaSocial ||
      etiologiaPotencialmenteGrave ||
      semiologiaPotencialmenteGrave;

  bool get mostrarDadosPaciente =>
    isAtendimento ||
    (isCobranca && emergenciaSelecionada != null);

  bool get mostrarRespostaAnterior =>
    isCobranca && emergenciaSelecionada != null;

  bool get isDesistencia => tipoLigacao == TipoLigacao.desistencia;

  bool get mostrarBuscaEmergencia =>
      isCobranca || isDesistencia;

  // Funções para alteração do valor
  void alterarTipoLigacao(TipoLigacao? valor) {
    tipoLigacao = valor;

    if (valor == TipoLigacao.amvImv) {
      apelido = Apelidos.rt3;
    } else {
      apelido = null;
    }
    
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

  void alterarDorCoceira(int index) {
    if (index == 0) {
      final valorAtual =
          respostasEspecificas['coceira'] ?? false;

      respostasEspecificas['coceira'] = !valorAtual;
    }

    if (index == 1) {
      final valorAtual =
          respostasEspecificas['dor'] ?? false;

      respostasEspecificas['dor'] = !valorAtual;
    }

    notifyListeners();
  }

  // REGRA PARA EXIBIR PERGUNTA DE TOMANDO OS REMÉDIOS
  void alterarEEpileptico(String? valor){
    respostasEspecificas['epileptico'] = valor;

    if (valor != 'sim') {
      respostasEspecificas.remove('estaTomandoOsRemedios');
    }

    notifyListeners();
  }

  bool get mostrarEstaTomandoOsRemedios =>
      respostasEspecificas['epileptico'] == 'sim';

  // REGRA PARA EXIBIR BATEU CABEÇA ANTES OU DEPOIS DA CONVULSÃO
  void alterarBateuACabeca(String? valor) {
    respostasEspecificas['bateuACabeca'] = valor;

    if (valor != 'sim') {
      respostasEspecificas.remove('bateuAntesOuDepoisDaConvulsao');
    }

    notifyListeners();
  }

  bool get mostrarBateuAntesOuDepoisDaConvulsao =>
      respostasEspecificas['bateuACabeca'] == 'sim';

  // REGRA PARA EXIBIR HOUVE MELHORA COM REMÉDIO DE FALTA DE AR
  void alterarUsoMedicacaoFaltaDeAr(String? valor) {
    respostasEspecificas['jaFezUsoMedicacaoFaltaDeAr'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('houveMelhoraComRemedio');
    }

    notifyListeners();
  }

  bool get mostrarHouveMelhoraRemedio =>
      respostasEspecificas['jaFezUsoMedicacaoFaltaDeAr'] == 'sim';

  // REGRA PARA EXIBIR QUAL DOENÇA MENTAL
   void alterarTemDoencaMental(String? valor) {
    respostasEspecificas['temDoencaMental'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('qualDoenca');
    }

    notifyListeners();
  }

  bool get mostrarQualDoenca =>
      respostasEspecificas['temDoencaMental'] == 'sim';

  // REGRA PARA EXIBIR QUE DOR ESTÁ SENTINDO
  void alterarSenteAlgumaDor(String? valor) {
    respostasEspecificas['senteAlgumaDor'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('queDorEstaSentindo');
    }

    notifyListeners();
  }

  bool get mostrarQueDorEstaSentindo =>
      respostasEspecificas['senteAlgumaDor'] == 'sim';

  // REGRA PARA EXIBIR QUAL TEMPO DE GRAVIDEZ
  void alterarEstaGestante(String? valor) {
    respostasEspecificas['estaGestante'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('tempoDeGravidez');
    }

    notifyListeners();
  }

  bool get mostrarTempoDeGravidez =>
      respostasEspecificas['estaGestante'] == 'sim';

  // REGRA PARA EXIBIR ONDE ESTÁ A MANCHA
  void alterarManchaVermelhaCorpo(String? valor) {
    respostasEspecificas['manchaVermelhaNoCorpo'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('ondeEstaAMancha');
    }

    notifyListeners();
  }

  bool get mostrarOndeEstaAMancha =>
      respostasEspecificas['manchaVermelhaNoCorpo'] == 'sim';

  // REGRA PARA EXIBIR QUANTAS CONTRAÇÕES A CADA 10 MINUTOS
  void alterarEstaComContracao(String? valor) {
    respostasEspecificas['estaComContracao'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('quantasContracoes10Min');
    }

    notifyListeners();
  }

  bool get mostrarQuantasContracoes10Min =>
      respostasEspecificas['estaComContracao'] == 'sim';

  // REGRA PARA EXIBIR A QUANTIDADE ENCHARCA UMA TOALHA
  void alterarFezesOuVomitoComSangue(String? valor) {
    respostasEspecificas['fezesOuVomitoComSangue'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('quantidadeEncharcaUmaToalha');
    }

    notifyListeners();
  }

  bool get mostrarQuantidadeEncharcaUmaToalha =>
      respostasEspecificas['fezesOuVomitoComSangue'] == 'sim';

  // REGRA PARA EXIBIR QUANTO TEMPO SEM USO DE ALCOOL
  void alterarUsouAlcool(String? valor) {
    respostasEspecificas['usouAlcool'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('quantoTempoSemAlcool');
    }

    notifyListeners();
  }

  bool get mostrarQuantoTempoSemAlcool =>
      respostasEspecificas['usouAlcool'] == 'sim';
  
  // REGRA PARA EXIBIR QUANTO TEMPO SEM USO DE DROGAS
  void alterarUsouDrogas(String? valor) {
    respostasEspecificas['usouDrogas'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('quantoTempoSemDrogas');
    }

    notifyListeners();
  }

  bool get mostrarQuantoTempoSemDrogas =>
      respostasEspecificas['usouDrogas'] == 'sim';

  // REGRA PARA EXIBIR COMO É ESSA DOR
  void alterarTemDorAbdominal(String? valor) {
    respostasEspecificas['temDorAbdominal'] = valor;
    
    if (valor != 'sim') {
      respostasEspecificas.remove('comoEEssaDor');
    }

    notifyListeners();
  }

  bool get mostrarComoEEssaDor =>
      respostasEspecificas['temDorAbdominal'] == 'sim';

  // Busca da emergência
  String tipoBuscaEmergencia = 'telefone';

  final TextEditingController buscaEmergenciaController =
      TextEditingController();

  List<EmergenciaModel> emergenciasEncontradas = [];

  EmergenciaModel? emergenciaSelecionada;

  void alterarTipoBuscaEmergencia(String? valor) {
    if (valor == null) return;

    tipoBuscaEmergencia = valor;

    buscaEmergenciaController.clear();
    emergenciasEncontradas.clear();
    emergenciaSelecionada = null;

    notifyListeners();
  }

  void limparBuscaEmergencia() {
    buscaEmergenciaController.clear();
    emergenciasEncontradas.clear();
    emergenciaSelecionada = null;

    notifyListeners();
  }

  void selecionarEmergencia(EmergenciaModel? emergencia) {
    emergenciaSelecionada = emergencia;
    notifyListeners();
  }

  void buscarEmergencias() {
    // TODO: QUANDO TIVER BACK SERÁ CHAMADO AQUI
    emergenciasEncontradas = [
      EmergenciaModel(
        telefoneSolicitante: '(11) 98765-4321',
        apelido: '(RC2) Alergia',
        logradouro: 'Avenida Exemplo 321, Mooca - SP',
        falaDoPaciente: 'Balbuciando',
        consegueFalar: 'Sim',
        mexeOsBracos: 'Não',
        mexeAsPernas: 'Sim',
        estaSangrando: 'Não',
        respiracaoPaciente: 'Normal',
        estaComFaltaDeAr: 'Não',
        corPeleNormal: 'Sim',
        peleQuenteOuFria: 'Quente',
      ),
    ];

    notifyListeners();
  }

  String get labelCampoBuscaEmergencia {
    switch (tipoBuscaEmergencia) {
      case 'telefone':
        return 'Informe o telefone do solicitante';

      case 'nome':
        return 'Informe o nome do solicitante';

      case 'logradouro':
        return 'Informe o logradouro';

      default:
        return '';
    }
  }

  // CONTROLLERS
  final TextEditingController alergicoAQueController = TextEditingController();
  final TextEditingController comoEEssaDorController = TextEditingController();
  final TextEditingController comoEstaEnxergandoController = TextEditingController();
  final TextEditingController comoEstaLinguaERostoController = TextEditingController();
  final TextEditingController comoEstaMovimentoESensibilidadeBracosController = TextEditingController();
  final TextEditingController comoEstaMovimentoESensibilidadePernasController = TextEditingController();
  final TextEditingController comoEstaUrinaController = TextEditingController();
  final TextEditingController comoEstaoBracosEPernasController = TextEditingController();
  final TextEditingController comoOcorreuController = TextEditingController();
  final TextEditingController consegueDeambularController = TextEditingController();
  final TextEditingController corDaPeleDosTesticulosController = TextEditingController();
  final TextEditingController corDoSangueController = TextEditingController();
  final TextEditingController deQueAlturaController = TextEditingController();
  final TextEditingController deformidadeNoToraxController = TextEditingController();
  final TextEditingController deformidadeNosBracosOuPernasController = TextEditingController();
  final TextEditingController doencaNoCoracaoController = TextEditingController();
  final TextEditingController dorToracicaController = TextEditingController();
  final TextEditingController emQualParteDoCorpoController = TextEditingController();
  final TextEditingController estaAparecendoParteDoBebeController = TextEditingController();
  final TextEditingController estaEmViaPublicaController = TextEditingController();
  final TextEditingController estavaDeCapaceteOuCintoController = TextEditingController();
  final TextEditingController estavaEmAmbienteFechadoOuInalouFumacaController = TextEditingController();
  final TextEditingController fazAlgumTratamentoController = TextEditingController();
  final TextEditingController foiQueimadoPeloQueController = TextEditingController();
  final TextEditingController formouBolhasController = TextEditingController();
  final TextEditingController haFogoOuFumacaController = TextEditingController();
  final TextEditingController haQuantoTempoIngeriuController = TextEditingController();
  final TextEditingController haRiscoDeDesabamentoController = TextEditingController();
  final TextEditingController haVazamentoDeAlgumaCoisaController = TextEditingController();
  final TextEditingController houveMelhoraRemedioController = TextEditingController();
  final TextEditingController houveQuedaController = TextEditingController();
  final TextEditingController houveTraumaController = TextEditingController();
  final TextEditingController jaTeveADorAntesController = TextEditingController();
  final TextEditingController jaTeveAvcController = TextEditingController();
  final TextEditingController ladoCorpoDormenteController = TextEditingController();
  final TextEditingController mergulhouDeCabecaController = TextEditingController();
  final TextEditingController ondeEstaAManchaController = TextEditingController();
  final TextEditingController ossoAparecendoController = TextEditingController();
  final TextEditingController perdeuOsSentidosController = TextEditingController();
  final TextEditingController qualDoencaController = TextEditingController();
  final TextEditingController qualSubstanciaEQuantidadeController = TextEditingController();
  final TextEditingController quandoComecouController = TextEditingController();
  final TextEditingController quandoComecouADorController = TextEditingController();
  final TextEditingController quandoComecouFaltaDeArController = TextEditingController();
  final TextEditingController quandoFoiAQuedaController = TextEditingController();
  final TextEditingController quandoFoiOEpisodioController = TextEditingController();
  final TextEditingController quandoIniciouSangramentoController = TextEditingController();
  final TextEditingController quantasCesareasPreviasController = TextEditingController();
  final TextEditingController quantasContracoes10MinController = TextEditingController();
  final TextEditingController quantasGestacoesAnterioresController = TextEditingController();
  final TextEditingController quantasVezesController = TextEditingController();
  final TextEditingController quantidadeEncharcaUmaToalhaController = TextEditingController();
  final TextEditingController quantoTempoFazController = TextEditingController();
  final TextEditingController quantoTempoSemAlcoolController = TextEditingController();
  final TextEditingController quantoTempoSemDrogasController = TextEditingController();
  final TextEditingController quantosAbortosAnterioresController = TextEditingController();
  final TextEditingController quantosEpisodiosController = TextEditingController();
  final TextEditingController quantosPartosAnterioresController = TextEditingController();
  final TextEditingController queDorEstaSentindoController = TextEditingController();
  final TextEditingController queimaduraOndeController = TextEditingController();
  final TextEditingController redeEletricaEstaAfetadaController = TextEditingController();
  final TextEditingController sangramentoTemCoagulosController = TextEditingController();
  final TextEditingController sangramentoUltrapassaRoupasController = TextEditingController();
  final TextEditingController sentindoMaisAlgumaCoisaController = TextEditingController();
  final TextEditingController temAlgumFerimentoController = TextEditingController();
  final TextEditingController temAlgumaDeformidadeController = TextEditingController();
  final TextEditingController temCostumeDeBeberController = TextEditingController();
  final TextEditingController temViscerasAparecendoController = TextEditingController();
  final TextEditingController tempoDeGravidezController = TextEditingController();
  final TextEditingController tentouOuFalandoSeMatarController = TextEditingController();
  final TextEditingController teveAlgumDesmaioController = TextEditingController();
  final TextEditingController teveQuantasVezesController = TextEditingController();
  final TextEditingController teveSangramentosAnterioresController = TextEditingController();
}