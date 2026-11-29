import 'package:flutter/material.dart';

class AbandonoCenaModal extends StatelessWidget {
  final String numeroEmergencia;
  final String ocorrenciaId;
  final String dataHora;
  final String? placaAmbulancia;
  final VoidCallback? onConfirmar;
  final String motivoAbandono;

  const AbandonoCenaModal({
    super.key,
    required this.numeroEmergencia,
    required this.ocorrenciaId,
    required this.dataHora,
    required this.motivoAbandono,
    this.placaAmbulancia,
    this.onConfirmar,
  });

  @override
  Widget build(BuildContext context) {
    const headerFooterBg = Color(0xFFFFA8A9);
    const buttonBg = Color(0xFFAA2527);

    return Dialog(
      alignment: Alignment.bottomCenter,
      insetPadding: const EdgeInsets.only(
        bottom: 0,
        left: 24,
        right: 24,
        top: 24,
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 960),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(16),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: headerFooterBg,
              padding: const EdgeInsets.all(16),
              child: const Text(
                'ABANDONO DE CENA',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ocorrência:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pushNamed(
                        '/selected_emergency',
                        arguments: ocorrenciaId,
                      );
                    },
                    child: Text(
                      'Emergência $numeroEmergencia',
                      style: const TextStyle(
                        color: Color(0xFF2563EB),
                        fontSize: 13,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Descrição do acontecimento:',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                    ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                    motivoAbandono,
                    style: const TextStyle(fontSize: 13),
                    ),
                  const SizedBox(height: 16),
                  Text(
                    'Registrado em: $dataHora',
                    style: const TextStyle(fontSize: 13),
                  ),
                  if (placaAmbulancia != null &&
                      placaAmbulancia!.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      'Ambulância: $placaAmbulancia',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ],
              ),
            ),
            Container(
              color: headerFooterBg,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 14,
              ),
              child: Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: () {
                    onConfirmar?.call();
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonBg,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 36,
                      vertical: 12,
                    ),
                  ),
                  child: const Text('OK'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}