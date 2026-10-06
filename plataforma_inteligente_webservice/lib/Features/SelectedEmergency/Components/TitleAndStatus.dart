import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Badges/StatusBadge.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Text/TextDesignSystem.dart';

class TitleAndStatus extends StatelessWidget {
  final String title;
  final String value;

  const TitleAndStatus({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextDesignSystem.title),
        StatusBadge(status: value)
      ],
    );
  }
}
