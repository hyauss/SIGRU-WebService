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
      case 'Com o TARM':
      case 'Com o MR':
      case 'Em deslocamento até emergência':
      case 'Em deslocamento até o hospital':
        bgColor = AppColors.statusBlue;
        break;
      case 'Aguardando empenho':
      case 'Aguardando instruções do MR':
      case 'Aguardando vaga no hospital':
      case 'Aguardando liberação do RO':
        bgColor = AppColors.statusYellow;
        break;
      case 'Em atendimento':
        bgColor = AppColors.statusGreen;
        break;
      case 'Realizando triagem':
      case 'Realizando tratamento no local':
      case 'Realizando passagem do caso':
        bgColor = const Color(0xFF9E35BE);
        textColor = Colors.white;
        break;
      case 'Reabastecendo materiais':
        bgColor = const Color(0xFFC7218D);
        textColor = Colors.white;
        break;
      case 'Disponível':
        bgColor = AppColors.statusGreen;
        break;
      case 'Indisponível':
      case 'Risco relatado':
        bgColor = AppColors.statusRed;
        break;
      case 'Aguardando finalização':
        bgColor = const Color(0xFFE9D8FD);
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