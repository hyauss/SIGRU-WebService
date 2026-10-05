import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class TextFieldComponent extends StatelessWidget {
  final String label;
  final int maxLines;
  final TextEditingController? controller;
  final ValueChanged<String?>? onChanged;
  final TextInputType keyboardType;
  final String? hintText;
  final MaskTextInputFormatter? inputFormatter;
  final double bottomPadding;

  const TextFieldComponent({
    super.key,
    required this.label,
    this.maxLines = 1,
    this.controller,
    this.onChanged,
    this.keyboardType = TextInputType.text,
    this.hintText,
    this.inputFormatter,
    this.bottomPadding = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            maxLines: maxLines,
            onChanged: onChanged,
            keyboardType: keyboardType,
            inputFormatters:
                inputFormatter != null ? [inputFormatter!] : null,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 8,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: const BorderSide(
                  color: Color(0xFFD8DADC),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: const BorderSide(
                  color: Color(0xFFD8DADC),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: const BorderSide(
                  color: Color(0xFFD8DADC),
                ),
              ),
              isDense: true,
            ),
          ),
        ],
      ),
    );
  }
}