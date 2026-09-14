import 'package:flutter/material.dart';

// Mapeamento dos perfis de usuário da Central de Regulação do SAMU / SIGRU
enum UserRole {
  assistantTechnician, // Técnico Auxiliar / TARM
  medicalRegulator,    // Médico Regulador
  radioOperator,       // Rádio Operador
  firstResponder,      // Socorrista / Equipe de Campo
}

class LoginViewModel extends ChangeNotifier {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool get obscurePassword => _obscurePassword;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  /// Autentica o usuário e retorna o seu perfil (UserRole)
  Future<UserRole?> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _errorMessage = 'Por favor, preencha todos os campos.';
      notifyListeners();
      return null;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Simula o tempo de resposta do servidor (2 segundos)
    await Future.delayed(const Duration(seconds: 2));

    _isLoading = false;
    notifyListeners();

    // SIMULAÇÃO DE PERFIL:
    // Para você testar agora antes do backend ficar pronto:
    // - Digitar "medico" no e-mail -> abre perfil Médico Regulador
    // - Digitar "radio" no e-mail -> abre perfil Rádio Operador
    // - Qualquer outro e-mail -> abre Técnico Auxiliar (TARM)
    if (email.contains('medico')) {
      return UserRole.medicalRegulator;
    } else if (email.contains('radio')) {
      return UserRole.radioOperator;
    } else {
      return UserRole.assistantTechnician; // Padrão
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}