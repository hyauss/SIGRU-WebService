import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/SecureStorage.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/PerguntasEspecificas/PerguntasEspecificasFactory.dart';
import 'NovaEmergenciaTarmService.dart';
import 'Models/EmergenciaModel.dart';

class NovaEmergenciaTarmViewModel extends ChangeNotifier {
  
  final NovaEmergenciaTarmService _tarmService = NovaEmergenciaTarmService();
  bool isSalvando = false;

  // Controladores dos dados da ocorrência
  final TextEditingController nomeSolicitanteController = TextEditingController();
  final TextEditingController telefoneSolicitanteController = TextEditingController();
  final TextEditingController municipioController = TextEditingController();
  final TextEditingController bairroController = TextEditingController();
  final TextEditingController logradouroController = TextEditingController();
  final TextEditingController numeroController = TextEditingController();
  final TextEditingController avenidaProximaController = TextEditingController();
  final TextEditingController pontoReferenciaAvenidaController = TextEditingController();
  final TextEditingController pontoReferenciaLocalController = TextEditingController();
  final TextEditingController descricaoOcorrenciaController = TextEditingController();
  final TextEditingController quantidadeVitimasController = TextEditingController();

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

  // Dados do ID da emergência
  String? idEmergencia;
  String? numeroEmergencia;
  bool carregandoId = false;
  String? erroId;

  NovaEmergenciaTarmViewModel() {
    motivoDesistenciaController.addListener(notifyListeners);
  }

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

  bool get mostrarBotaoRegistrar {
    final telefonePreenchido =
        telefoneSolicitanteController.text.trim().isNotEmpty;

    final tipoPreenchido = tipoLigacao != null;

    if (!telefonePreenchido || !tipoPreenchido) {
      return false;
    }

    if (isCobranca) {
      return emergenciaSelecionada != null;
    }

    if (isDesistencia) {
      return emergenciaSelecionada != null &&
          motivoDesistenciaController.text.trim().isNotEmpty;
    }

    return true;
  }

  bool get mostrarMotivoDesistencia =>
    isDesistencia && emergenciaSelecionada != null;

  // Funções para alteração do valor
  void alterarTipoLigacao(TipoLigacao? valor, {bool limparDados = true}) {
    // Se o tipo não mudou, não limpa nada.
    if (tipoLigacao == valor) return;

    final trocaEntreAtendimentoEImv =
      (tipoLigacao == TipoLigacao.atendimento &&
          valor == TipoLigacao.amvImv) ||
      (tipoLigacao == TipoLigacao.amvImv &&
          valor == TipoLigacao.atendimento);

    // Limpa os dados relacionados ao tipo anterior.
    if (limparDados) {
      if (!trocaEntreAtendimentoEImv) {
        limparDadosOcorrencia();
      }
      limparDadosPaciente();
      limparPerguntasEspecificas();
      limparBuscaEmergencia();
    }

    tipoLigacao = valor;

    if (valor == TipoLigacao.amvImv) {
      apelido = Apelidos.rt3;
    } else {
      apelido = null;
    }

    if (valor == TipoLigacao.cobranca ||
        valor == TipoLigacao.desistencia) {
      tipoBuscaEmergencia = 'telefone';

      final telefone = telefoneSolicitanteController.text.trim();

      if (telefone.isNotEmpty) {
        buscaEmergenciaController.text = telefone;
      }
    }

    notifyListeners();
  }

  void alterarApelido(Apelidos? valor) {
    // Se o apelido não mudou, não limpa nada.
    if (apelido == valor) return;

    if (valor == Apelidos.rt3 && !isAmvImv) {
      alterarTipoLigacao(TipoLigacao.amvImv, limparDados: false);
    }

    // Limpa somente as perguntas específicas.
    limparPerguntasEspecificas();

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

  void limparPerguntasEspecificas() {
    respostasEspecificas.clear();

    alergicoAQueController.clear();
    comoEEssaDorController.clear();
    comoEstaEnxergandoController.clear();
    comoEstaLinguaERostoController.clear();
    comoEstaMovimentoESensibilidadeBracosController.clear();
    comoEstaMovimentoESensibilidadePernasController.clear();
    comoEstaUrinaController.clear();
    comoEstaoBracosEPernasController.clear();
    comoOcorreuController.clear();
    consegueDeambularController.clear();
    corDaPeleDosTesticulosController.clear();
    corDoSangueController.clear();
    deQueAlturaController.clear();
    deformidadeNoToraxController.clear();
    deformidadeNosBracosOuPernasController.clear();
    doencaNoCoracaoController.clear();
    dorToracicaController.clear();
    emQualParteDoCorpoController.clear();
    estaAparecendoParteDoBebeController.clear();
    estaEmViaPublicaController.clear();
    estavaDeCapaceteOuCintoController.clear();
    estavaEmAmbienteFechadoOuInalouFumacaController.clear();
    fazAlgumTratamentoController.clear();
    foiQueimadoPeloQueController.clear();
    formouBolhasController.clear();
    haFogoOuFumacaController.clear();
    haQuantoTempoIngeriuController.clear();
    haRiscoDeDesabamentoController.clear();
    haVazamentoDeAlgumaCoisaController.clear();
    houveMelhoraRemedioController.clear();
    houveQuedaController.clear();
    houveTraumaController.clear();
    jaTeveADorAntesController.clear();
    jaTeveAvcController.clear();
    ladoCorpoDormenteController.clear();
    mergulhouDeCabecaController.clear();
    ondeEstaAManchaController.clear();
    ossoAparecendoController.clear();
    perdeuOsSentidosController.clear();
    qualDoencaController.clear();
    qualSubstanciaEQuantidadeController.clear();
    quandoComecouController.clear();
    quandoComecouADorController.clear();
    quandoComecouFaltaDeArController.clear();
    quandoFoiAQuedaController.clear();
    quandoFoiOEpisodioController.clear();
    quandoIniciouSangramentoController.clear();
    quantasCesareasPreviasController.clear();
    quantasContracoes10MinController.clear();
    quantasGestacoesAnterioresController.clear();
    quantasVezesController.clear();
    quantidadeEncharcaUmaToalhaController.clear();
    quantoTempoFazController.clear();
    quantoTempoSemAlcoolController.clear();
    quantoTempoSemDrogasController.clear();
    quantosAbortosAnterioresController.clear();
    quantosEpisodiosController.clear();
    quantosPartosAnterioresController.clear();
    queDorEstaSentindoController.clear();
    queimaduraOndeController.clear();
    redeEletricaEstaAfetadaController.clear();
    sangramentoTemCoagulosController.clear();
    sangramentoUltrapassaRoupasController.clear();
    sentindoMaisAlgumaCoisaController.clear();
    temAlgumFerimentoController.clear();
    temAlgumaDeformidadeController.clear();
    temCostumeDeBeberController.clear();
    temViscerasAparecendoController.clear();
    tempoDeGravidezController.clear();
    tentouOuFalandoSeMatarController.clear();
    teveAlgumDesmaioController.clear();
    teveQuantasVezesController.clear();
    teveSangramentosAnterioresController.clear();
  }

  void limparDadosOcorrencia() {
    municipioController.clear();
    bairroController.clear();
    logradouroController.clear();
    numeroController.clear();
    avenidaProximaController.clear();
    pontoReferenciaAvenidaController.clear();
    pontoReferenciaLocalController.clear();
    descricaoOcorrenciaController.clear();
    quantidadeVitimasController.clear();

    forteValenciaSocial = false;
    etiologiaPotencialmenteGrave = false;
    semiologiaPotencialmenteGrave = false;
  }

  void limparDadosPaciente() {
    falaDoPaciente = null;
    consegueFalar = null;
    mexeOsBracos = null;
    mexeAsPernas = null;
    respiracaoPaciente = null;
    estaComFaltaDeAr = null;
    corPeleNormal = null;
    peleQuenteOuFria = null;
    estaSangrando = null;
    quantoOndeSangrando = null;
    queixasAdicionais = null;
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
  bool buscaEmergenciaRealizada = false;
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
    buscaEmergenciaRealizada = false;

    notifyListeners();
  }

  void limparBuscaEmergencia() {
    buscaEmergenciaController.clear();
    emergenciasEncontradas.clear();
    emergenciaSelecionada = null;
    buscaEmergenciaRealizada = false;
    motivoDesistenciaController.clear();

    notifyListeners();
  }

  void selecionarEmergencia(EmergenciaModel? emergencia) {
    if (emergenciaSelecionada?.id != emergencia?.id) {
      motivoDesistenciaController.clear();
    }

    emergenciaSelecionada = emergencia;
    notifyListeners();
  }

  Future<void> buscarEmergencias() async {
    try {
      final token = await SecureStorage.getToken();

      final results = await _tarmService.buscarEmergencias(
        token: token,
        tipo: tipoBuscaEmergencia,
        query: buscaEmergenciaController.text.trim(),
      );

      const statusAtivos = {
        'ABERTA',
        'EM_TRIAGEM',
        'EM_REGULACAO',
        'AGUARDANDO_DESPACHO',
        'EM_ATENDIMENTO',
        'EM_TRANSPORTE',
        'NO_HOSPITAL',
      };

      emergenciasEncontradas = results
          .where((e) => statusAtivos.contains(e['status']))
          .map((e) => EmergenciaModel.fromJson(e))
          .toList();

      buscaEmergenciaRealizada = true;
    } catch (e) {
      emergenciasEncontradas = [];
      buscaEmergenciaRealizada = true;
    }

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
  final TextEditingController motivoDesistenciaController = TextEditingController();

  Future<bool> salvarEmergencia(BuildContext context, {String? motivoCancelamento, String? descricaoCancelamento,}) async {
    final isCancelamento = motivoCancelamento != null;

    if (!isCancelamento && tipoLigacao == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, selecione o tipo da ligação.'),
          backgroundColor: Colors.orange,
        ),
      );
      return false;
    }

    if (telefoneSolicitanteController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, informe o telefone do solicitante.'),
          backgroundColor: Colors.orange,
        ),
      );
      return false;
    }

    if (!isCancelamento && (isAtendimento || isAmvImv)) {
      if (municipioController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Por favor, informe o município.'),
            backgroundColor: Colors.orange,
          ),
        );
        return false;
      }

      if (logradouroController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Por favor, informe o logradouro.'),
            backgroundColor: Colors.orange,
          ),
        );
        return false;
      }

      if (pontoReferenciaLocalController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Por favor, informe o ponto de referência do local.'),
            backgroundColor: Colors.orange,
          ),
        );
        return false;
      }

      if (apelido == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Por favor, selecione o apelido da ocorrência.'),
            backgroundColor: Colors.orange,
          ),
        );
        return false;
      }
    }

    if (isCobranca && (emergenciaSelecionada == null || emergenciaSelecionada!.id.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecione uma emergência válida para a cobrança.'),
          backgroundColor: Colors.orange,
        ),
      );
      return false;
    }

    if (isDesistencia) {
      if (emergenciaSelecionada == null ||
          emergenciaSelecionada!.id.isEmpty ||
          motivoDesistenciaController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Selecione uma emergência válida e informe o motivo da desistência.',
            ),
            backgroundColor: Colors.orange,
          ),
        );
        return false;
      }
    }

    if (idEmergencia == null || idEmergencia!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível gerar o ID da emergência.'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    isSalvando = true;
    notifyListeners();

    try {
      final token = await SecureStorage.getToken();

      final perguntasEspecificasModel =
          PerguntasEspecificasFactory.fromMap(
        apelido,
        Map<String, dynamic>.from(respostasEspecificas),
      );

      final respostasEspecificasParaEnvio =
          perguntasEspecificasModel?.toMap() ?? {};

      final triagemParaEnvio = <String, dynamic>{
        if (!isCobranca) ...{
          'apelido': apelido?.label,
          'descricaoOcorrencia': descricaoOcorrenciaController.text.trim(),
          'forteValenciaSocial': forteValenciaSocial,
          'etiologiaPotencialmenteGrave': etiologiaPotencialmenteGrave,
          'semiologiaPotencialmenteGrave': semiologiaPotencialmenteGrave,
          'respostasEspecificas': respostasEspecificasParaEnvio,
        },
        if (isAmvImv)
          'quantidadeVitimas':
              int.tryParse(quantidadeVitimasController.text.trim()),
        'falaDoPaciente': falaDoPaciente,
        'consegueFalar': consegueFalar,
        'mexeOsBracos': mexeOsBracos,
        'mexeAsPernas': mexeAsPernas,
        'respiracaoPaciente': respiracaoPaciente,
        'estaComFaltaDeAr': estaComFaltaDeAr,
        'corPeleNormal': corPeleNormal,
        'peleQuenteOuFria': peleQuenteOuFria,
        'estaSangrando': estaSangrando,
        'quantoOndeSangrando': quantoOndeSangrando,
        'queixasAdicionais': queixasAdicionais,
      };

      final response = await _tarmService.registrarEmergencia(
        token: token,
        id: idEmergencia,
        tipoLigacao: tipoLigacao?.label,
        ocorrenciaAssociadaId:(isCobranca || isDesistencia) ? emergenciaSelecionada?.id : null,
        motivoDesistencia: isDesistencia ? motivoDesistenciaController.text.trim() : null,
        solicitante: {
          'nome': nomeSolicitanteController.text.trim(),
          'telefone': telefoneSolicitanteController.text.trim(),
        },
        localizacao: {
          'municipio': municipioController.text.trim(),
          'bairro': bairroController.text.trim(),
          'logradouro': logradouroController.text.trim(),
          'numero': numeroController.text.trim(),
          'avenidaProxima': avenidaProximaController.text.trim(),
          'referenciaAvenida': pontoReferenciaAvenidaController.text.trim(),
          'referenciaLocal': pontoReferenciaLocalController.text.trim(),
        },
        triagemTarm: triagemParaEnvio,
        cancelamento: motivoCancelamento != null
            ? {
                'motivo': motivoCancelamento,
                'descricao': descricaoCancelamento ?? '',
              }
            : null,
      );

      if (context.mounted) {
        final id = response['id'] ?? '';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Ocorrência registrada com sucesso! ${id.isNotEmpty ? '(ID: $id)' : ''}'),
            backgroundColor: Colors.green,
          ),
        );
      }
      return true;
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao salvar ocorrência: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return false;
    } finally {
      isSalvando = false;
      notifyListeners();
    }
  }

  Future<void> gerarIdEmergencia() async {
    carregandoId = true;
    erroId = null;
    notifyListeners();

    try {
      final token = await SecureStorage.getToken();

      final response = await _tarmService.reservarId(
        token: token,
      );

      idEmergencia = response['id']?.toString();
      numeroEmergencia = response['numeroEmergencia']?.toString();
    } catch (e) {
      erroId = e.toString();
      debugPrint('Erro ao gerar ID da emergência: $e');
    } finally {
      carregandoId = false;
      notifyListeners();
    }
  }

  Future<void> descartarIdEmergencia() async {
    final id = idEmergencia;

    if (id == null) return;

    final token = await SecureStorage.getToken();

    await _tarmService.descartarId(
      id: id,
      token: token,
    );

    idEmergencia = null;
    numeroEmergencia = null;
    notifyListeners();
  }

  @override
  void dispose() {
    nomeSolicitanteController.dispose();
    telefoneSolicitanteController.dispose();
    municipioController.dispose();
    bairroController.dispose();
    logradouroController.dispose();
    numeroController.dispose();
    avenidaProximaController.dispose();
    pontoReferenciaAvenidaController.dispose();
    pontoReferenciaLocalController.dispose();
    descricaoOcorrenciaController.dispose();
    buscaEmergenciaController.dispose();
    motivoDesistenciaController.dispose();
    quantidadeVitimasController.dispose();
    super.dispose();
  }
}