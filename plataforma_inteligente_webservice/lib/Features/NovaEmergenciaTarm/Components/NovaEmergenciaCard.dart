import 'package:flutter/material.dart';

class NovaEmergenciaCard extends StatelessWidget {
  final Widget child;

  const NovaEmergenciaCard({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: child,
    );
  }
}