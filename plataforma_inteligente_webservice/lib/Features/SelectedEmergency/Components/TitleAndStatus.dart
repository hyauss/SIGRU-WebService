import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Badges/StatusBadge.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Badges/MotivoBadge.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Text/TextDesignSystem.dart';

class TitleAndStatus extends StatelessWidget {
  final String title;
  final String value;

  const TitleAndStatus({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    const motivos = [
      'Finalizado',
      'Desistência',
      'MR orientou',
      'Cancelado',
      'Atendimento realizado',
      'Atendido por outro órgão',
    ];

    final isMotivo = motivos.contains(value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextDesignSystem.title),
        isMotivo
          ? MotivoBadge(motivo: value)
          : StatusBadge(status: value),
      ],
    );
  }
}