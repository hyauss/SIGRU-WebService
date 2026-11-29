import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/MedicoReguladorEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';

class MedicoReguladorActionButton extends StatelessWidget {
  final TipoAcaoMR acaoTipo;
  final VoidCallback onPressed;

  const MedicoReguladorActionButton({
    Key? key,
    required this.acaoTipo,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String label;
    Color backgroundColor;
    IconData iconData;

    switch (acaoTipo) {
      case TipoAcaoMR.regular:
        label = 'Regular';
        backgroundColor = AppColors.primaryBlack;
        iconData = Icons.chevron_right;
        break;
      case TipoAcaoMR.riscoRelatado:
        label = 'Risco relatado';
        backgroundColor = const Color(0xFFB82225);
        iconData = Icons.chevron_right;
        break;
      case TipoAcaoMR.definirConduta:
        label = 'Definir conduta';
        backgroundColor = const Color(0xFF2D4396);
        iconData = Icons.chevron_right;
        break;
      case TipoAcaoMR.finalizar:
        label = 'Finalizar';
        backgroundColor = const Color(0xFF235C53);
        iconData = Icons.check;
        break;
      case TipoAcaoMR.nenhuma:
        return const SizedBox.shrink();
    }

    return SizedBox(
      height: 32,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 6),
            Icon(
              iconData,
              size: 20, // Seta maior proporcional ao texto da captura do Figma
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}