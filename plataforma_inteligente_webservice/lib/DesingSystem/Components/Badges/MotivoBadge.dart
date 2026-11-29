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
        bgColor = const Color(0xFFE5E7EB); // Cinza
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
      case 'Atendido por outro órgão':
        bgColor = const Color(0xFFEDEA9E); // Verde amarelado
        break;
      case 'Abandono de cena':
      case 'ABANDONO_CENA':
        bgColor = const Color(0xFFAA2527);
        textColor = Colors.white;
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
          fontFamily: 'Inter',
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}