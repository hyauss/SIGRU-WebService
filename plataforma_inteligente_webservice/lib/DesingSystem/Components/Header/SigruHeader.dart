import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/Login/ViewModel/LoginViewModel.dart';
import 'package:provider/provider.dart';

class SigruHeader extends StatelessWidget {

  const SigruHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1.0),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo / Nome do Sistema
          const Text(
            'SIGRU',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              color: Colors.black,
            ),
          ),

          // Botão Desconectar / Logout
          InkWell(
            onTap: () async {
              await context.read<LoginViewModel>().logout();
              Navigator.pushReplacementNamed(context, '/');

            },
            borderRadius: BorderRadius.circular(4),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: const [
                  Text(
                    'Desconectar',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.logout,
                    size: 16,
                    color: Colors.black87,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}