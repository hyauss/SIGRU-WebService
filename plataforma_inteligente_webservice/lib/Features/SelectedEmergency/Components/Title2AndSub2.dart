import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Text/TextDesignSystem.dart';

class Title2AndSub2 extends StatelessWidget {
  final String title;
  final String value;

  const Title2AndSub2({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextDesignSystem.title2),
        Text(value, style: TextDesignSystem.subtitle2),
      ],
    );
  }
}
