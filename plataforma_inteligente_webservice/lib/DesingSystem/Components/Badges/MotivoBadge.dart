import 'package:flutter/material.dart';

class MotivoBadge extends StatelessWidget {
  final String motivo;

  const MotivoBadge({Key? key, required this.motivo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor = Colors.black87;

    switch (motivo) {
      case 'Finalizado':
        bgColor = const Color(0xFFD0E8FF); // Azul claro
        break;
      case 'Desistência':
        bgColor = const Color(0xFFE2E8F0); // Cinza
        break;
      case 'MR orientou':
        bgColor = const Color(0xFFE9D5FF); // Lilás / Roxo
        break;
      case 'Cancelado':
        bgColor = const Color(0xFFFFD6D6); // Vermelho / Rosa
        break;
      case 'Atendimento realizado':
        bgColor = const Color(0xFFD2F8D2); // Verde
        break;
      case 'Atendido por terceiros':
        bgColor = const Color(0xFFECFCCB); // Verde amarelado
        break;
      case 'Outro órgão acionado':
        bgColor = const Color(0xFFFED7AA); // Laranja
        break;
      default:
        bgColor = const Color(0xFFF2F2F2);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        motivo,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}