import 'package:flutter/material.dart';
// Importa a tela de Login que criamos na pasta Features
import 'Features/Login/View/LoginView.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIGRU Web',
      debugShowCheckedModeBanner: false, // Remove a faixa de "Debug" no canto da tela
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        useMaterial3: true,
      ),
      // Define a LoginView como a tela inicial do sistema
      home: const LoginView(), 
    );
  }
}
