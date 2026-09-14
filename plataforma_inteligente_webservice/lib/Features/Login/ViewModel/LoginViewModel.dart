import 'package:flutter/material.dart';

class LoginViewModel extends ChangeNotifier {
  // Controladores para capturar o que o usuário digita nos campos
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Estado para alternar a visibilidade da senha (oculto por padrão)
  bool _obscurePassword = true;
  bool get obscurePassword => _obscurePassword;

  // Estado de carregamento do botão (spinner)
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Mensagem de erro caso a validação falhe
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Função para alternar entre mostrar/esconder a senha
  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners(); // Avisa a View para redesenhar a tela
  }

  // Função para realizar a autenticação
  Future<bool> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    // Validação simples dos campos
    if (email.isEmpty || password.isEmpty) {
      _errorMessage = 'Por favor, preencha todos os campos.';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Simula uma chamada de API do backend (2 segundos de espera)
    await Future.delayed(const Duration(seconds: 2));

    _isLoading = false;
    notifyListeners();

    // Retorna verdadeiro indicando login bem-sucedido
    return true;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}