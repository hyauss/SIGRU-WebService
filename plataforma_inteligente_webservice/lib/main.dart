import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Services e ViewModels Globais
import 'package:plataforma_inteligente_webservice/Features/Login/Service/LoginService.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Service/TokenService.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/ViewModel/LoginViewModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyService.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyViewModel.dart';

// Views do Sistema (Login, TARM, MR e Detalhes)
import 'package:plataforma_inteligente_webservice/Features/Login/View/LoginView.dart';
import 'package:plataforma_inteligente_webservice/Features/EmergenciasAtivas/ActiveEmergencieView.dart';
import 'package:plataforma_inteligente_webservice/Features/HistoricoEmergencias/HistoricoEmergencieView.dart';
import 'package:plataforma_inteligente_webservice/Features/EmergenciasAtivas/EmergenciasMainView.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/NovaEmergenciaTarmView.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyView.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/MedicoReguladorMainView.dart';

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
          create: (_) => SelectedEmergencyViewModel(SelectedEmergencyService()),
        ),
      ],
      child: MaterialApp(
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
        
        // Altere aqui a rota inicial conforme o perfil que deseja testar no momento:
        // - '/tarm_ativas'            -> Tela Principal do TARM
        // - '/medico_regulador_ativas' -> Tela Principal do Médico Regulador
        initialRoute: '/medico_regulador_ativas',

        routes: {
          // 1. Autenticação
          '/': (context) => const LoginView(),

          // 2. Módulo TARM (Telefonista Auxiliar de Regulação Médica)
          '/tarm_ativas': (context) => const EmergenciasMainView(),
          '/nova_emergencia': (context) => const NovaEmergenciaTarmView(),

          // 3. Módulo Médico Regulador (MR)
          '/medico_regulador_ativas': (context) => const MedicoReguladorMainView(),

          // 4. Compartilhados
          '/emergencias_ativas': (context) => const ActiveEmergencieView(),
          '/historico_emergencias': (context) => const HistoricoEmergencieView(),
          '/selected_emergency': (context) {
            final id = ModalRoute.of(context)?.settings.arguments as String?;
            if (id == null) {
              return const SelectedEmergencyView(id: '1');
            }
            return SelectedEmergencyView(id: id);
          },
        },
      ),
    );
  }
}