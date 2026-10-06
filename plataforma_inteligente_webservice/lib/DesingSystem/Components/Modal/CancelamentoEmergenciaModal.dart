import 'package:flutter/material.dart';

class CancelamentoEmergenciaModal extends StatefulWidget {
  final Function(String motivo, String descricao) onConfirmar;

  const CancelamentoEmergenciaModal({
    super.key,
    required this.onConfirmar,
  });

  @override
  State<CancelamentoEmergenciaModal> createState() =>
      _CancelamentoEmergenciaModalState();
}

class _CancelamentoEmergenciaModalState
    extends State<CancelamentoEmergenciaModal> {
  String? _motivoSelecionado;

  final TextEditingController _descricaoController =
      TextEditingController();

  final List<String> _motivos = const [
    'Não confirmado',
    'Atendido por terceiros',
    'Duplicidade',
    'Ocorrência em outro município',
    'Melhora no quadro',
  ];

  bool get _isFormValid =>
      _motivoSelecionado != null &&
      _descricaoController.text.trim().isNotEmpty;

  @override
  void dispose() {
    _descricaoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color modalColor = Color(0xFFFF9999);
    const Color buttonColor = Color(0xFFB82225);

    return Theme(
        data: Theme.of(context).copyWith(
        textTheme: Theme.of(context).textTheme.apply(
            fontFamily: 'Inter',
        ),
    ),
    child: Dialog(
        alignment: Alignment.bottomCenter,
        insetPadding: const EdgeInsets.only(
            bottom: 0,
            left: 20,
            right: 20,
            top: 24,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 960),
            decoration: const BoxDecoration(
            color: Color(0xFFFFDADA),
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
            ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
                // Cabeçalho
                Container(
                color: modalColor,
                padding: const EdgeInsets.symmetric(vertical: 26),
                child: const Text(
                    'QUAL O MOTIVO DO CANCELAMENTO?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                ),
                ),

                // Conteúdo
                Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    const Text(
                        'Motivo*',
                        style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        ),
                    ),
                    const SizedBox(height: 6),

                    SizedBox(
                        width: 200,
                        child: DropdownButtonFormField<String>(
                        value: _motivoSelecionado,
                        isExpanded: true,
                        decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                            ),
                            border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: BorderSide.none,
                            ),
                        ),
                        items: _motivos
                            .map(
                                (motivo) => DropdownMenuItem<String>(
                                value: motivo,
                                child: Text(
                                    motivo,
                                    style: const TextStyle(fontSize: 12),
                                ),
                                ),
                            )
                            .toList(),
                        onChanged: (value) {
                            setState(() {
                            _motivoSelecionado = value;
                            });
                        },
                        ),
                    ),

                    const SizedBox(height: 22),

                    TextField(
                        controller: _descricaoController,
                        onChanged: (_) => setState(() {}),
                        minLines: 2,
                        maxLines: 4,
                        decoration: InputDecoration(
                        hintText: 'Explique o motivo aqui....',
                        hintStyle: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF777777),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.all(14),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide.none,
                        ),
                        ),
                    ),
                    ],
                ),
                ),

                // Rodapé
                Container(
                color: modalColor,
                padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 26,
                ),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    SizedBox(
                        height: 44,
                        width: 162,
                        child: ElevatedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: buttonColor,
                            elevation: 0,
                            side: const BorderSide(
                            color: buttonColor,
                            width: 2,
                            ),
                            shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            ),
                        ),
                        child: const Text(
                            'Voltar',
                            style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            ),
                        ),
                        ),
                    ),

                    SizedBox(
                        height: 44,
                        child: ElevatedButton(
                        onPressed: _isFormValid
                            ? () {
                                widget.onConfirmar(
                                    _motivoSelecionado!,
                                    _descricaoController.text.trim(),
                                );

                                Navigator.of(context).pop();
                                }
                            : null,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: buttonColor,
                            disabledBackgroundColor:
                                const Color(0xFF7F7F7F),
                            foregroundColor: Colors.white,
                            disabledForegroundColor:
                                const Color(0xFFD1D5DB),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                            horizontal: 26,
                            ),
                            shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            ),
                        ),
                        child: const Text(
                            'Cancelar emergência',
                            style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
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
        ),
    );
  }
}