import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Services e ViewModels
import 'package:plataforma_inteligente_webservice/Features/Login/Service/LoginService.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Service/TokenService.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/ViewModel/LoginViewModel.dart';

// Views
import 'package:plataforma_inteligente_webservice/Features/Login/View/LoginView.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyView.dart';
import 'package:plataforma_inteligente_webservice/Features/EmergenciasAtivas/ActiveEmergencieView.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/NovaEmergenciaTarmView.dart';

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
      ],
      child: MaterialApp(
        title: 'SIGRU Web',
        debugShowCheckedModeBanner: false, // Remove a faixa de "Debug" no canto da tela
        theme: ThemeData(
          colorScheme: const ColorScheme.light(
            primary: Colors.black,
            onPrimary: Colors.white,
            surface: Colors.white,
            onSurface: Colors.black,
          ),
          useMaterial3: true,
        ),
        
        // Define qual tela abre assim que o app inicia:
        // - Use '/' para iniciar na tela de Login
        // - Use '/emergencias_ativas' se quiser testar a nova tela diretamente
        initialRoute: '/emergencias_ativas',

        routes: {
          '/': (context) => const LoginView(),
          '/emergencias_ativas': (context) => const ActiveEmergencieView(),
          '/selected_emergency': (context) => const SelectedEmergencyView(),
          'SelectedEmergencyView': (context) => const SelectedEmergencyView(),
          '/nova_emergencia': (context) => const NovaEmergenciaTarmView(),
        },
      ),
    );
  }
}