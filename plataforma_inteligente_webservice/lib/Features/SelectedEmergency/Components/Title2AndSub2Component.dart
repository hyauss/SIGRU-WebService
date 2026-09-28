import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Text/TextDesignSystem.dart';

class Title2AndSub2Component extends StatelessWidget {
  final String title;
  final String value;

  const Title2AndSub2Component({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 300,
          height: 19,),
        Text(title, style: TextDesignSystem.title2),
        Text(value, style: TextDesignSystem.subtitle2),
      ],
    );
  }
}
