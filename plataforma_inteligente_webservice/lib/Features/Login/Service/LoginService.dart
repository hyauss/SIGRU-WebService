import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/ApiConfig.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Models/LoginResponseModel.dart';

class LoginService {
  Future<LoginResponseModel> login(
    String email,
    String senha,
  ) async {
    // Codifique a string para evitar problemas com caracteres especiais na URL

    // Construa a URL com os parâmetros
    final url = Uri.parse('${ApiConfig.baseUrl}/auth/loginCRU');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json', // Cabeçalho opcional
        },
        body: jsonEncode({'senha': senha, 'email': email}),
      );

      // Verifique a resposta do servidor
      if (response.statusCode == 200) {
        return LoginResponseModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Erro ao realizar login: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erro ao realizar login: $e');
    }
  }
}
