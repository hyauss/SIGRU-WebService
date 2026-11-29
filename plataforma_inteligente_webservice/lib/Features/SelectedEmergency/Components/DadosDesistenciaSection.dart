import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Text/TextDesignSystem.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergencySection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';

class DadosDesistenciaSection extends StatelessWidget {
    final String? motivo;
    final DateTime? dataSolicitacao;
    final VoidCallback? onAbrirSolicitacao;

    const DadosDesistenciaSection({
        super.key,
        required this.motivo,
        required this.dataSolicitacao,
        required this.onAbrirSolicitacao,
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
        return EmergencySection(
            title: 'Dados da desistência',
            columns: 4,
            children: [
                if (motivo != null && motivo!.trim().isNotEmpty)
                    Title2AndSub2Component(
                        title: 'Motivo',
                        value: motivo!,
                    ),

                Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        const SizedBox(
                            width: 300,
                            height: 19,
                        ),

                        const Text(
                            'Solicitação',
                            style: TextDesignSystem.title2,
                        ),

                        InkWell(
                            onTap: onAbrirSolicitacao,
                            child: Text(
                                dataSolicitacao != null
                                    ? 'Desistência solicitada em ${formatarData(dataSolicitacao!)}.'
                                    : 'Acessar solicitação de desistência',
                                style: TextDesignSystem.subtitle2.copyWith(
                                    color: const Color(0xFF2877A3),
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.underline,
                                    decorationColor: const Color(0xFF2877A3),
                                ),
                            ),
                        ),
                    ],
                ),
            ],
        );
    }
}