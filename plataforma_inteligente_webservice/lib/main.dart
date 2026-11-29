import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Modal/DesistenciaSolicitacao.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/CruWebSocketService.dart';
import 'package:plataforma_inteligente_webservice/Features/EmergenciasAtivas/ActiveEmergencieView.dart';
import 'package:plataforma_inteligente_webservice/Features/EmergenciasAtivas/EmergenciasMainView.dart';
import 'package:plataforma_inteligente_webservice/Features/HistoricoEmergencias/HistoricoEmergencieView.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Models/UserRoleEnum.dart';
// Services e ViewModels Globais
import 'package:plataforma_inteligente_webservice/Features/Login/Service/LoginService.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Service/TokenService.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/View/LoginView.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/ViewModel/LoginViewModel.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/DefinirCondutaEmergenciaMrView.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/DefinirCondutaMrViewModel.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/MedicoReguladorMainView.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/RegularEmergenciaMr/RegularEmergenciaMrView.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/RegularEmergenciaMr/RegularEmergenciaMrViewModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/NovaEmergenciaTarmView.dart';
import 'package:plataforma_inteligente_webservice/Features/RadioOperador/PainelPrincipal/PainelPrincipalView.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyService.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyView.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyViewModel.dart';
import 'package:provider/provider.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/MedicoReguladorEmergencieService.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/MedicoReguladorEmergencieViewModel.dart';
import 'package:plataforma_inteligente_webservice/Features/RadioOperador/PainelPrincipal/PainelPrincipalService.dart';
import 'package:plataforma_inteligente_webservice/Features/RadioOperador/PainelPrincipal/PainelPrincipalViewModel.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Modal/AbandonoCenaModal.dart';
import 'package:plataforma_inteligente_webservice/Features/EmergenciasAtivas/ActiveEmergencieViewModel.dart';
import 'package:plataforma_inteligente_webservice/Features/EmergenciasAtivas/ActiveEmergencieService.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => LoginViewModel(LoginService(), TokenService()),
        ),
        ChangeNotifierProvider(
          create: (_) =>
            SelectedEmergencyViewModel(SelectedEmergencyService()),
        ),
        ChangeNotifierProvider(
          create: (_) => MedicoReguladorEmergencieViewModel(
            MedicoReguladorEmergencieService(),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => PainelPrincipalViewModel(
            PainelPrincipalService(),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ActiveEmergencieViewModel(
            ActiveEmergencieService(),
          ),
        ),
      ],
      child: const AppComNotificacoes(),
    );
  }
}

class AppComNotificacoes extends StatefulWidget {
  const AppComNotificacoes({super.key});

  @override
  State<AppComNotificacoes> createState() => _AppComNotificacoesState();
}

class _AppComNotificacoesState extends State<AppComNotificacoes> {
  final GlobalKey<NavigatorState> _navigatorKey =
      GlobalKey<NavigatorState>();

  final CruWebSocketService _webSocketService = CruWebSocketService();

  LoginViewModel? _loginViewModel;

  bool _conectado = false;
  bool _conectando = false;
  bool _modalAberto = false;
  bool _encerrando = false;

  final List<Map<String, dynamic>> _notificacoesPendentes = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final loginViewModel = context.read<LoginViewModel>();

    if (_loginViewModel != loginViewModel) {
      _loginViewModel?.removeListener(_verificarAutenticacao);
      _loginViewModel = loginViewModel;
      _loginViewModel!.addListener(_verificarAutenticacao);
    }

    _verificarAutenticacao();
  }

  void _verificarAutenticacao() {
    final role = _loginViewModel?.role;

    final usuarioAutorizado =
        role == UserRoleEnum.medicalRegulator ||
        role == UserRoleEnum.radioOperator ||
        role == UserRoleEnum.assistantTechnician;

    debugPrint(
      '[WS CRU] Role: $role | '
      'Autorizado: $usuarioAutorizado | '
      'Conectado: $_conectado | '
      'Conectando: $_conectando | '
      'Encerrando: $_encerrando',
    );

    if (usuarioAutorizado && !_conectado && !_conectando && !_encerrando) {
      debugPrint('[WS CRU] Iniciando conexão WebSocket...');
      _conectarWebSocket();
    } else if (!usuarioAutorizado && (_conectado || _conectando)) {
      debugPrint('[WS CRU] Desconectando WebSocket...');
      _desconectarWebSocket();
    }
  }

  Future<void> _conectarWebSocket() async {
    debugPrint('[WS CRU] Entrou no método _conectarWebSocket');
    
    _conectando = true;

    try {
      await _webSocketService.conectar(
        onDesistencia: (dados) {
          if (!mounted || _encerrando) return;

          _notificacoesPendentes.add(dados);
          _exibirProximaNotificacao();
        },

        onTriagemConcluida: (dados) async {
          if (!mounted || _encerrando) return;

          if (_loginViewModel?.role != UserRoleEnum.medicalRegulator) {
            return;
          }

          debugPrint(
            '[WS CRU] Triagem concluída na ocorrência: '
            '${dados['ocorrenciaId']}',
          );

          await context
              .read<MedicoReguladorEmergencieViewModel>()
              .loadEmergencias(silencioso: true);
        },

        onRiscoRelatado: (dados) async {
          if (!mounted || _encerrando) return;

          if (_loginViewModel?.role != UserRoleEnum.medicalRegulator) {
            return;
          }

          debugPrint(
            '[WS CRU] Risco relatado na ocorrência: '
            '${dados['ocorrenciaId']}',
          );

          await context
              .read<MedicoReguladorEmergencieViewModel>()
              .loadEmergencias(silencioso: true);
        },

        onAguardandoLiberacaoRo: (dados) async {
          if (!mounted || _encerrando) return;

          if (_loginViewModel?.role != UserRoleEnum.radioOperator) {
            return;
          }

          debugPrint(
            '[WS CRU] Ambulância aguardando liberação do RO: '
            '${dados['placaAmbulancia']}',
          );

          await context
            .read<PainelPrincipalViewModel>()
            .loadPanel(silencioso: true);
        },

        onAtualizarPainelRo: (dados) async {
          if (!mounted || _encerrando) return;

          if (_loginViewModel?.role != UserRoleEnum.radioOperator) {
            return;
          }

          debugPrint('[WS CRU] Atualização solicitada para o painel RO');

          await context
              .read<PainelPrincipalViewModel>()
              .loadPanel(silencioso: true);
        },

        onAbandonoCena: (dados) {
          if (!mounted || _encerrando) return;

          debugPrint(
            '[WS CRU] Abandono de cena na ocorrência: '
            '${dados['ocorrenciaId']}',
          );

          final role = _loginViewModel?.role;

          // Atualiza o painel do Rádio Operador.
          if (role == UserRoleEnum.radioOperator) {
            context
                .read<PainelPrincipalViewModel>()
                .loadPanel(silencioso: true);
          }

          // Atualiza a lista de emergências do Médico Regulador.
          if (role == UserRoleEnum.medicalRegulator) {
            context
                .read<MedicoReguladorEmergencieViewModel>()
                .loadEmergencias(silencioso: true);
          }

          // Adiciona a notificação à fila compartilhada.
          _notificacoesPendentes.add(dados);
          _exibirProximaNotificacao();
        },

        onAtualizarEmergenciasMr: (dados) async {
          if (!mounted || _encerrando) return;

          if (_loginViewModel?.role != UserRoleEnum.medicalRegulator) {
            return;
          }

          debugPrint('[WS CRU] Atualizando emergências do MR');

          await context
              .read<MedicoReguladorEmergencieViewModel>()
              .loadEmergencias(silencioso: true);
        },

        onAguardandoFinalizacaoMr: (dados) async {
          if (!mounted || _encerrando) return;

          if (_loginViewModel?.role != UserRoleEnum.medicalRegulator) {
            return;
          }

          debugPrint(
            '[WS CRU] Ambulância liberada. Atualizando MR: '
            '${dados['ocorrenciaId']}',
          );

          await context
              .read<MedicoReguladorEmergencieViewModel>()
              .loadEmergencias(silencioso: true);
        },

        onEmergenciaFinalizada: (dados) async {
          if (!mounted || _encerrando) return;

          final role = _loginViewModel?.role;

          debugPrint(
            '[WS CRU] Emergência finalizada: ${dados['ocorrenciaId']}',
          );

          if (role == UserRoleEnum.radioOperator) {
            await context
                .read<PainelPrincipalViewModel>()
                .loadPanel(silencioso: true);
          }

          if (role == UserRoleEnum.assistantTechnician) {
            await context
                .read<ActiveEmergencieViewModel>()
                .loadEmergencias(silencioso: true);
          }
        },

        onAtualizarEmergenciasTarm: (dados) async {
          if (!mounted || _encerrando) return;

          if (_loginViewModel?.role != UserRoleEnum.assistantTechnician) {
            return;
          }

          debugPrint(
            '[WS TARM] Atualizando emergência: ${dados['ocorrenciaId']}'
            ' | Status: ${dados['status']}',
          );

          await context
              .read<ActiveEmergencieViewModel>()
              .loadEmergencias(silencioso: true);

          debugPrint('[WS TARM] Lista de emergências atualizada!');
        },
      );

      if (!mounted) {
        await _webSocketService.desconectar();
        return;
      }

      final role = _loginViewModel?.role;
      if (role != UserRoleEnum.medicalRegulator &&
          role != UserRoleEnum.radioOperator &&
          role != UserRoleEnum.assistantTechnician) {
        await _webSocketService.desconectar();
        return;
      }

      _conectado = true;
    } catch (e) {
      debugPrint('[WS CRU] Falha na conexão: $e');
    } finally {
      _conectando = false;
    }
  }

  Future<void> _desconectarWebSocket() async {
    if (_encerrando) return;

    _encerrando = true;
    _conectado = false;
    _notificacoesPendentes.clear();

    try {
      await _webSocketService.desconectar();
    } finally {
      _encerrando = false;
    }
  }

  Future<void> _exibirProximaNotificacao() async {
    if (_modalAberto || _notificacoesPendentes.isEmpty) return;

    final navigator = _navigatorKey.currentState;
    if (navigator == null) return;

    _modalAberto = true;

    final dados = _notificacoesPendentes.removeAt(0);

    final dataOriginal = dados['dataHora']?.toString() ?? '';
    String dataFormatada = dataOriginal;

    final data = DateTime.tryParse(dataOriginal);

    if (data != null) {
      String doisDigitos(int numero) =>
          numero.toString().padLeft(2, '0');

      dataFormatada =
          '${doisDigitos(data.day)}/${doisDigitos(data.month)}/${data.year} '
          'às ${doisDigitos(data.hour)}:${doisDigitos(data.minute)}';
    }

    try {
      if (dados['tipo'] == 'DESISTENCIA') {
        await showDialog<void>(
          context: navigator.context,
          barrierDismissible: false,
          builder: (context) => DesistenciaSolicitacaoModal(
            ocorrenciaOriginalId:
                dados['ocorrenciaOriginalId']?.toString() ?? '',
            solicitacaoCancelada:
                dados['solicitacaoCancelada']?.toString() ?? '',
            dataHora: dataFormatada,
            motivoCancelamento:
                dados['motivoCancelamento']?.toString() ?? '',
          ),
        );

        // O modal foi fechado. Atualiza a lista correspondente ao perfil.
        if (!mounted || _encerrando) return;

        final role = _loginViewModel?.role;

        if (role == UserRoleEnum.medicalRegulator) {
          debugPrint('[WS CRU] Desistência confirmada. Atualizando MR.');

          await context
              .read<MedicoReguladorEmergencieViewModel>()
              .loadEmergencias(silencioso: true);
        }

        if (role == UserRoleEnum.radioOperator) {
          debugPrint('[WS CRU] Desistência confirmada. Atualizando RO.');

          await context
              .read<PainelPrincipalViewModel>()
              .loadPanel(silencioso: true);
        }
      } else if (dados['tipo'] == 'ABANDONO_CENA') {
        await showDialog<void>(
          context: navigator.context,
          barrierDismissible: false,
          builder: (context) => AbandonoCenaModal(
            numeroEmergencia:
                dados['numeroEmergencia']?.toString() ?? '',
            ocorrenciaId:
                dados['ocorrenciaId']?.toString() ?? '',
            dataHora: dataFormatada,
            placaAmbulancia:
                dados['placaAmbulancia']?.toString(),
            motivoAbandono: dados['motivoAbandono']?.toString() ?? '',
          ),
        );
      }
    } finally {
      _modalAberto = false;

      if (mounted && _notificacoesPendentes.isNotEmpty) {
        _exibirProximaNotificacao();
      }
    }
  }

  @override
  void dispose() {
    _loginViewModel?.removeListener(_verificarAutenticacao);
    _webSocketService.desconectar();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'SIGRU Web',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: Colors.black,
          onPrimary: Colors.white,
          surface: Colors.white,
          onSurface: Colors.black,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginView(),
        '/tarm_ativas': (context) => const EmergenciasMainView(),
        '/nova_emergencia': (context) => const NovaEmergenciaTarmView(),
        '/medico_regulador_ativas': (context) => const MedicoReguladorMainView(),
        '/emergencias_ativas': (context) => const ActiveEmergencieView(),
        '/historico_emergencias': (context) => const HistoricoEmergencieView(),
        '/selected_emergency': (context) {
          final id = ModalRoute.of(context)?.settings.arguments as String?;
          if (id == null) {
            return const SelectedEmergencyView(id: '1');
          }
          return SelectedEmergencyView(id: id);
        },
        '/painel_principal': (context) => const PainelPrincipalView(),
        '/regular_emergencia_mr': (context) {
          final id = ModalRoute.of(context)?.settings.arguments as String?;

          if (id == null || id.isEmpty) {
            return const Scaffold(
              body: Center(
                child: Text('Nenhuma emergência selecionada.'),
              ),
            );
          }

          return ChangeNotifierProvider(
            create: (_) => RegularEmergenciaMrViewModel(),
            child: RegularEmergenciaMrView(id: id),
          );
        },
        '/definir_conduta_mr': (context) {
          final id = ModalRoute.of(context)?.settings.arguments as String?;

          if (id == null || id.isEmpty) {
            return const Scaffold(
              body: Center(
                child: Text('Nenhuma emergência selecionada.'),
              ),
            );
          }
          return ChangeNotifierProvider(
            create: (_) => DefinirCondutaMrViewModel(),
            child: DefinirCondutaEmergenciaMrView(id: id),
          );
        },
      },
    );
  }
}