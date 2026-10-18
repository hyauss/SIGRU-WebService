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
        bgColor = AppColors.statusBlue;
        break;
      case 'Aguardando empenho':
        bgColor = AppColors.statusYellow;
        break;
      case 'Em atendimento':
        bgColor = AppColors.statusGreen;
        break;
      case 'Risco relatado':
        bgColor = AppColors.statusRed;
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