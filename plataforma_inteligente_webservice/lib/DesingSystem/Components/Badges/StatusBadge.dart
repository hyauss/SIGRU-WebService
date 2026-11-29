import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import '../Color/AppColors.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({Key? key, required this.status}) : super(key: key);

  StatusBadge.fromEnum(StatusEmergencia statusEnum, {Key? key})
      : status = statusEnum.label,
        super(key: key);

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor = Colors.black87;

    switch (status) {
      case 'Disponível':
        bgColor = const Color(0xFF336017);
        textColor = Colors.white;
        break;

      case 'Em deslocamento até emergência':
      case 'Em deslocamento até o hospital':
        bgColor = const Color(0xFF255096);
        textColor = Colors.white;
        break;

      case 'Aguardando empenho':
      case 'Aguardando instruções do MR':
      case 'Aguardando vaga no hospital':
      case 'Aguardando liberação do RO':
        bgColor = const Color(0xFFBE8E35);
        textColor = Colors.black;
        break;

      case 'Realizando triagem':
      case 'Realizando tratamento no local':
      case 'Realizando passagem do caso':
        bgColor = const Color(0xFF7E2E97);
        textColor = Colors.white;
        break;

      case 'Reabastecendo materiais':
        bgColor = const Color(0xFFEE82C8);
        textColor = Colors.black;
        break;

      case 'Com o TARM':
      case 'Com o MR':
        bgColor = AppColors.statusBlue;
        break;

      case 'Em atendimento':
        bgColor = AppColors.statusGreen;
        break;

      case 'Indisponível':
        bgColor = const Color(0xFFE5E5E5);
        textColor = Colors.black;
        break;
      case 'Risco relatado':
        bgColor = AppColors.statusRed;
        break;

      case 'Aguardando finalização':
        bgColor = const Color(0xFFE9D8FD);
        break;

      case 'Abandono de cena':
      case 'ABANDONO_CENA':
        bgColor = const Color(0xFFAA2527);
        textColor = Colors.white;
        break;
      
      case 'Aguardando confirmação da ambulância':
        bgColor = const Color(0xFFBE8E35);
        textColor = Colors.black;
        break;

      default:
        bgColor = AppColors.backgroundWhenPill;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        status,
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