import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/SecureStorage.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Models/LoginResponseModel.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Models/UserModel.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Models/UserRoleEnum.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Service/LoginService.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Service/TokenService.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginService _loginService;
  final TokenService _tokenService;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool isLoading = false;
  String? error;
  LoginResponseModel? loginResponse;
  UserModel? user;
  bool obscurePassword = true;

  LoginViewModel(this._loginService, this._tokenService) {
    loadUserFromStorage();
  }

  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      error = 'Por favor, preencha todos os campos.';
      notifyListeners();
      return;
    }

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final response = await _loginService.login(email,password);

      loginResponse = response;

      // 🔐 salva o token com segurança
      await SecureStorage.saveToken(response.token);
      await loadUserFromStorage();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUserFromStorage() async {
    try {
      final token = await SecureStorage.getToken();

      if (token != null &&
          token.isNotEmpty &&
          !_tokenService.isExpired(token)) {

        user = _tokenService.fromToken(token);

        debugPrint(
          '[AUTH] Usuário restaurado: ${user?.role}',
        );
      } else {
        user = null;

        debugPrint('[AUTH] Nenhuma sessão válida encontrada');
      }
    } catch (e) {
      user = null;
      debugPrint('[AUTH] Erro ao restaurar sessão: $e');
    }

    notifyListeners();
  }

  String get id => user?.id ?? "";
  UserRoleEnum get role => user?.role ?? UserRoleEnum.unidentified;
  
  /// 🔍 usado no app start / splash
  Future<bool> isLoggedIn() async {
    final token = await SecureStorage.getToken();
    return token != null;
  }

  /// 🚪 logout
  Future<void> logout() async {
    await SecureStorage.deleteToken();

    loginResponse = null;
    user = null;

    notifyListeners();
  }
}
