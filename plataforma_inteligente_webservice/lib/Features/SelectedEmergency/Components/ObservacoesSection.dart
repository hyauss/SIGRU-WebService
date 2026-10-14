import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergencySection.dart';

class ObservacoesSection extends StatelessWidget {
    final NovaEmergenciaModel occurrence;
    final List<NovaEmergenciaModel> cobrancas;
    final void Function(String id) onAbrirEmergencia;

    const ObservacoesSection({
        super.key,
        required this.occurrence,
        required this.cobrancas,
        required this.onAbrirEmergencia,
    });

    String formatarData(DateTime data) {
        final dia = data.day.toString().padLeft(2, '0');
        final mes = data.month.toString().padLeft(2, '0');
        final hora = data.hour.toString().padLeft(2, '0');
        final minuto = data.minute.toString().padLeft(2, '0');

        return '$dia/$mes/${data.year} às $hora:$minuto';
    }

    @override
    Widget build(BuildContext context) {
        final observacoes = <Widget>[];

        for (final cobranca in cobrancas) {
            if (cobranca.registradaEm == null) continue;

            observacoes.add(
                Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                        onPressed: () => onAbrirEmergencia(cobranca.id),
                        style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            alignment: Alignment.centerLeft,
                        ),
                        child: Text(
                            'Breviedade solicitada em ${formatarData(cobranca.registradaEm!)}.',
                            style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF2877A3),
                                decoration: TextDecoration.underline,
                                decorationColor: Color(0xFF2877A3),
                                decorationThickness: 1,
                            ),
                        ),
                    ),
                ),
            );
        }

        return EmergencySection(
            title: "Observações",
            useWrap: false,
            children: observacoes,
        );
    }
}