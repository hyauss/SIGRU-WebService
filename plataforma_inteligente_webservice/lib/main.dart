import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Service/LoginService.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Service/TokenService.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/ViewModel/LoginViewModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyView.dart';
import 'package:provider/provider.dart';

import 'Features/Login/View/LoginView.dart';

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
        initialRoute: 'SelectedEmergencyView',
        routes: {
          '/': (context) => LoginView(),
          'SelectedEmergencyView':(context) => SelectedEmergencyView(),
        },
         
      ),
    );
  }
}
