import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Models/UserModel.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/Models/UserRoleEnum.dart';

class TokenService {
  UserModel fromToken(String token) {
    final decoded = JwtDecoder.decode(token);
    return UserModel(
      id: decoded['id'],
      role: UserRoleEnum.fromString(decoded['tipo'] as String),
    );
  }

  bool isExpired(String token) {
    return JwtDecoder.isExpired(token);
  }
}
