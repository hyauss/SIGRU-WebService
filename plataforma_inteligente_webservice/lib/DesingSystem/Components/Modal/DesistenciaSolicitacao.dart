import 'package:flutter/material.dart';

class DesistenciaSolicitacaoModal extends StatelessWidget {
  final String solicitacaoCancelada;
  final String dataHora;
  final String motivoCancelamento;
  final VoidCallback? onConfirmar;
  final VoidCallback? onLinkTap;
  final String ocorrenciaOriginalId;

  const DesistenciaSolicitacaoModal({
    Key? key,
    required this.solicitacaoCancelada,
    required this.dataHora,
    required this.motivoCancelamento,
    this.onConfirmar,
    this.onLinkTap,
    required this.ocorrenciaOriginalId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Cores fiéis ao protótipo do Figma
    const Color headerFooterBg = Color(0xFFFFD8A8); // Salmão / Laranja claro
    const Color buttonBg = Color(0xFFF97316);       // Laranja do botão OK

    return Dialog(
      alignment: Alignment.bottomCenter,
      insetPadding: const EdgeInsets.only(bottom: 0, left: 24, right: 24, top: 24),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 960),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Cabeçalho Salmão / Laranja Claro
            Container(
              color: headerFooterBg,
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: const Text(
                'DESISTÊNCIA DE SOLICITAÇÃO',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  letterSpacing: 0.5,
                ),
              ),
            ),

            // 2. Conteúdo (Fundo Branco)
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Solicitação desistida:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  InkWell(
                    onTap: () {
                      if (onLinkTap != null) {
                        onLinkTap!();
                      } else {
                        final navigator = Navigator.of(context);
                        navigator.pop();

                        navigator.pushNamed(
                          '/selected_emergency',
                          arguments: ocorrenciaOriginalId,
                        );
                      }
                    },
                    child: Text(
                      '$solicitacaoCancelada solicitada em $dataHora',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF2563EB),
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Motivo da desistência:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    motivoCancelamento,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF374151),
                    ),
                  ),
                ],
              ),
            ),

            // 3. Rodapé Salmão / Laranja Claro com Botão OK
            Container(
              color: headerFooterBg,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    height: 38,
                    child: ElevatedButton(
                      onPressed: () {
                        if (onConfirmar != null) {
                          onConfirmar!();
                        }
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonBg,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 36),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        'OK',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}