import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Text/TextDesignSystem.dart';

class TitleComponent extends StatelessWidget {
  final String title;

  const TitleComponent({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return
        Text(title, style: TextDesignSystem.title);
  }
}
