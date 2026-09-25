import 'package:flutter/material.dart';

Widget? optionalField({
  required String title,
  required String? value,
  required Widget Function({
    required String title,
    required String value,
  }) builder,
}) {

  if (value == null || value.isEmpty) {
    return null;
  }

  return builder(
    title: title,
    value: value,
  );
}