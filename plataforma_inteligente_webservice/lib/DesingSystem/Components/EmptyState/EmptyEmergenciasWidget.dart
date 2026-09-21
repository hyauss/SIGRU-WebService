import 'package:flutter/material.dart';

class EmptyEmergenciasWidget extends StatelessWidget {
  const EmptyEmergenciasWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 60),
          Icon(
            Icons.assignment_outlined,
            size: 64,
            color: Colors.grey.shade800,
          ),
          const SizedBox(height: 16),
          const Text(
            'Sem emergências ativas',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}