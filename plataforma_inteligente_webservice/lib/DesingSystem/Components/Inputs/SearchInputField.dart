import 'package:flutter/material.dart';
import '../Color/AppColors.dart';

class SearchInputField extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String hintText;
  final double width;

  const SearchInputField({
    Key? key,
    required this.onChanged,
    this.hintText = 'Buscar...',
    this.width = 220,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 36,
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
          prefixIcon: const Icon(Icons.search, size: 16, color: AppColors.textSecondary),
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: AppColors.borderGrey),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: AppColors.borderGrey),
          ),
        ),
      ),
    );
  }
}