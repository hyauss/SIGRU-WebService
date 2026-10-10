import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/DropDown/DropDownComponent.dart';

class CancelamentoEmergenciaModal extends StatefulWidget {
    final Future<bool> Function(String motivo, String descricao) onConfirmar;
    final List<String>? motivos;
    final String? motivoInicial;
    final bool bloquearMotivo;

    const CancelamentoEmergenciaModal({
        super.key,
        required this.onConfirmar,
        this.motivos,
        this.motivoInicial,
        this.bloquearMotivo = false,
    });

    @override
    State<CancelamentoEmergenciaModal> createState() =>
        _CancelamentoEmergenciaModalState();
}

class _CancelamentoEmergenciaModalState extends State<CancelamentoEmergenciaModal> {
    
    @override
    void initState() {
        super.initState();
        _motivoSelecionado = widget.motivoInicial;
    }

    String? _motivoSelecionado;
    bool _isConfirmando = false;

    final TextEditingController _descricaoController =
        TextEditingController();

    final List<String> _motivosPadrao = const [
        'Não confirmado',
        'Atendido por terceiros',
        'Ocorrência em outro município',
        'Melhora no quadro',
    ];

    bool get _isFormValid =>
        !_isConfirmando &&
        _motivoSelecionado != null &&
        _descricaoController.text.trim().isNotEmpty;

    Future<void> _confirmarCancelamento() async {
        if (!_isFormValid) return;

        setState(() {
            _isConfirmando = true;
        });

        try {
            final sucesso = await widget.onConfirmar(
                _motivoSelecionado!,
                _descricaoController.text.trim(),
            );

            if (!mounted) return;

            if (sucesso) {
                Navigator.of(context).pop(true);
            }
        } catch (e) {
            if (!mounted) return;

            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text('Erro ao cancelar emergência: $e'),
                ),
            );
        } finally {
            if (mounted) {
                setState(() {
                    _isConfirmando = false;
                });
            }
        }
    }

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
                                padding: const EdgeInsets.symmetric(
                                    vertical: 26,
                                ),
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
                                padding: const EdgeInsets.fromLTRB(
                                    16,
                                    20,
                                    16,
                                    18,
                                ),
                                child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                        SizedBox(
                                            width: 850,
                                            child: DropDownComponent<String>(
                                                label: 'Motivo*',
                                                items: widget.motivos ?? _motivosPadrao,
                                                itemLabel: (motivo) => motivo,
                                                value: _motivoSelecionado,
                                                enabled: !widget.bloquearMotivo,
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
                                                hintText:
                                                    'Explique o motivo aqui....',
                                                hintStyle: const TextStyle(
                                                    fontSize: 12,
                                                    color: Color(0xFF777777),
                                                ),
                                                filled: true,
                                                fillColor: Colors.white,
                                                contentPadding:
                                                    const EdgeInsets.all(14),
                                                border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(18),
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                        SizedBox(
                                            height: 44,
                                            width: 162,
                                            child: ElevatedButton(
                                                onPressed: () =>
                                                    Navigator.of(context).pop(),
                                                style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        Colors.white,
                                                    foregroundColor:
                                                        buttonColor,
                                                    elevation: 0,
                                                    side: const BorderSide(
                                                        color: buttonColor,
                                                        width: 2,
                                                    ),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                    14,
                                                                ),
                                                        ),
                                                ),
                                                child: const Text(
                                                    'Voltar',
                                                    style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                    ),
                                                ),
                                            ),
                                        ),

                                        SizedBox(
                                            height: 44,
                                            child: ElevatedButton(
                                                onPressed: _isFormValid ? _confirmarCancelamento : null,
                                                style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        buttonColor,
                                                    disabledBackgroundColor:
                                                        const Color(0xFF7F7F7F),
                                                    foregroundColor:
                                                        Colors.white,
                                                    disabledForegroundColor:
                                                        const Color(0xFFD1D5DB),
                                                    elevation: 0,
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                            horizontal: 26,
                                                        ),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                    14,
                                                                ),
                                                        ),
                                                ),
                                                child: Text(
                                                    _isConfirmando ? 'Cancelando...' : 'Cancelar emergência',
                                                    style: const TextStyle(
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
