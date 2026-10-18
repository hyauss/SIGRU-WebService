import 'package:flutter/material.dart';

class RiscoRelatadoModal extends StatefulWidget {
  final String numeroChamado;
  final String relatoEquipe;
  final Future<void> Function(String orgao, String retorno) onConfirmar;

  const RiscoRelatadoModal({
    Key? key,
    required this.numeroChamado,
    required this.relatoEquipe,
    required this.onConfirmar,
  }) : super(key: key);

  @override
  State<RiscoRelatadoModal> createState() => _RiscoRelatadoModalState();
}

class _RiscoRelatadoModalState extends State<RiscoRelatadoModal> {
  final TextEditingController _orgaoController = TextEditingController();
  final TextEditingController _retornoController = TextEditingController();

  bool _isSaving = false;

  bool get _isFormValid =>
      _orgaoController.text.trim().isNotEmpty &&
      _retornoController.text.trim().isNotEmpty;

  @override
  void dispose() {
    _orgaoController.dispose();
    _retornoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
            // 1. Cabeçalho Rosa/Salmão do Figma
            Container(
              color: const Color(0xFFFF9999),
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: const Text(
                'RISCO RELATADO',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  letterSpacing: 0.5,
                ),
              ),
            ),

            // 2. Corpo do Modal (Fundo Branco com os Campos)
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Relato da equipe de atendimento:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.relatoEquipe.trim().isEmpty
                      ? 'Relato da equipe não informado.'
                      : widget.relatoEquipe,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF374151),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Campo 1: Órgão acionado
                  const Text(
                    'Qual o órgão acionado?*',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _orgaoController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Color(0xFFB82225)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Campo 2: Retorno do órgão
                  const Text(
                    'Qual retorno o órgão deu após acionamento?*',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _retornoController,
                    onChanged: (_) => setState(() {}),
                    maxLines: 2,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Color(0xFFB82225)),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 3. Rodapé Rosa/Salmão do Figma (Envolvendo os botões)
            Container(
              color: const Color(0xFFFF9999),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Botão Voltar (Fundo branco, borda vermelha, formato pílula)
                  SizedBox(
                    height: 42,
                    child: ElevatedButton(
                      onPressed: _isSaving
                        ? null
                        : () => Navigator.of(context).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFFB82225),
                        elevation: 0,
                        side: const BorderSide(
                          color: Color(0xFFB82225),
                          width: 1.5,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 36),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'Voltar',
                        style: TextStyle(
                          color: Color(0xFFB82225),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),

                  // Botão Relatar acionamento (Cinza quando desabilitado, Vermelho quando ativo)
                  SizedBox(
                    height: 42,
                    child: ElevatedButton(
                      onPressed: !_isFormValid || _isSaving
                        ? null
                        : () async {
                            setState(() => _isSaving = true);

                            try {
                              await widget.onConfirmar(
                                _orgaoController.text.trim(),
                                _retornoController.text.trim(),
                              );

                              if (!mounted) return;

                              Navigator.of(context).pop(true);
                            } catch (e) {
                              if (!mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Erro ao registrar acionamento: $e'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } finally {
                              if (mounted) {
                                setState(() => _isSaving = false);
                              }
                            }
                          },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isFormValid
                            ? const Color(0xFFB82225)
                            : const Color(0xFF7F7F7F),
                        disabledBackgroundColor: const Color(0xFF7F7F7F),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: Text(
                        'Relatar acionamento',
                        style: TextStyle(
                          color: _isFormValid
                              ? Colors.white
                              : const Color(0xFFD1D5DB),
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