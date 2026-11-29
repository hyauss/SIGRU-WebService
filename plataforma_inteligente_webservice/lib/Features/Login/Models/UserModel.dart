import 'package:plataforma_inteligente_webservice/Features/Login/Models/UserRoleEnum.dart';

class UserModel {
  final String id;
  final UserRoleEnum role;

  UserModel({required this.id, required this.role});
}
