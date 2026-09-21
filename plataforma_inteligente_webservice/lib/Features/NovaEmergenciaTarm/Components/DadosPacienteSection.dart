import 'package:flutter/material.dart';

import '../ViewModel/NovaEmergenciaTarmViewModel.dart';

class DadosPacienteSection extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const DadosPacienteSection({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 32),

        Text(
          'Dados do paciente',
          style: Theme.of(context).textTheme.titleLarge,
        ),

        const SizedBox(height: 24),

        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            labelText: 'Como está a fala do paciente?',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Normal',
              child: Text('Normal'),
            ),
            DropdownMenuItem(
              value: 'Alterada',
              child: Text('Alterada'),
            ),
          ],
          onChanged: (value) {},
        ),

        const SizedBox(height: 16),

        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            labelText: 'Consegue falar?',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Sim',
              child: Text('Sim'),
            ),
            DropdownMenuItem(
              value: 'Não',
              child: Text('Não'),
            ),
          ],
          onChanged: (value) {},
        ),

        const SizedBox(height: 16),

        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            labelText: 'Mexe os braços?',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Sim',
              child: Text('Sim'),
            ),
            DropdownMenuItem(
              value: 'Não',
              child: Text('Não'),
            )],
          onChanged: (value) {},
        ),

        const SizedBox(height: 16),

        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            labelText: 'Mexe as pernas?',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Sim',
              child: Text('Sim'),
            ),
            DropdownMenuItem(
              value: 'Não',
              child: Text('Não'),
            ),
          ],
          onChanged: (value) {},
        ),

        const SizedBox(height: 16),

        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            labelText: 'Está sangrando?',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Sim',
              child: Text('Sim'),
            ),
            DropdownMenuItem(
              value: 'Não',
              child: Text('Não'),
            ),
          ],
          onChanged: (value) {},
        ),

        const SizedBox(height: 16),

        TextField(
          decoration: const InputDecoration(
            labelText: 'Quanto e onde está sangrando?',
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 16),

        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            labelText: 'Como está a respiração do paciente?',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Normal',
              child: Text('Normal'),
            ),
            DropdownMenuItem(
              value: 'Alterada',
              child: Text('Alterada'),
            ),
          ],
          onChanged: (value) {},
        ),

        const SizedBox(height: 16),

        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            labelText: 'Está com falta de ar?',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Sim',
              child: Text('Sim'),
            ),
            DropdownMenuItem(
              value: 'Não',
              child: Text('Não'),
            ),
          ],
          onChanged: (value) {},
        ),

        const SizedBox(height: 16),

        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            labelText: 'Cor da pele normal?',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Sim',
              child: Text('Sim'),
            ),
            DropdownMenuItem(
              value: 'Não',
              child: Text('Não'),
            ),
          ],
          onChanged: (value) {},
        ),

        const SizedBox(height: 16),

        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            labelText: 'Pele quente ou fria?',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Quente',
              child: Text('Quente'),
            ),
            DropdownMenuItem(
              value: 'Fria',
              child: Text('Fria'),
            ),
          ],
          onChanged: (value) {},
        ),

        const SizedBox(height: 16),

        TextField(
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Queixas adicionais',
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}