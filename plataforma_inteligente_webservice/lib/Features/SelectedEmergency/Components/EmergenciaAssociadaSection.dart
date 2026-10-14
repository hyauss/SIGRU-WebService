import 'package:flutter/material.dart';

import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergencySection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';

class EmergenciaAssociadaSection extends StatelessWidget {
    final NovaEmergenciaModel emergenciaAssociada;
    final VoidCallback onAcessarEmergencia;

    const EmergenciaAssociadaSection({
        super.key,
        required this.emergenciaAssociada,
        required this.onAcessarEmergencia,
    });

    @override
    Widget build(BuildContext context) {
        return EmergencySection(
            title: 'Emergência associada',
            children: [
                ...[
                    optionalField(
                        title: 'Número',
                        value: emergenciaAssociada.numeroEmergencia,
                        builder: ({required title, required value}) =>
                            Title2AndSub2Component(
                                title: title,
                                value: value,
                            ),
                    ),
                    optionalField(
                        title: 'Apelido',
                        value: emergenciaAssociada.apelido?.label,
                        builder: ({required title, required value}) =>
                            Title2AndSub2Component(
                                title: title,
                                value: value,
                            ),
                    ),
                    optionalField(
                        title: 'Logradouro',
                        value: emergenciaAssociada.logradouro,
                        builder: ({required title, required value}) =>
                            Title2AndSub2Component(
                                title: title,
                                value: value,
                            ),
                    ),
                    optionalField(
                        title: 'Nome do solicitante',
                        value: emergenciaAssociada.nomeSolicitante,
                        builder: ({required title, required value}) =>
                            Title2AndSub2Component(
                                title: title,
                                value: value,
                            ),
                    ),
                ].whereType<Widget>(),
                SizedBox(
                    height: 40,
                    child: ElevatedButton(
                        onPressed: onAcessarEmergencia,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryBlack,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                            ),
                        ),
                        child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                                Text(
                                    'Acessar emergência',
                                    style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                    ),
                                ),
                                SizedBox(width: 6),
                                Icon(
                                    Icons.chevron_right,
                                    size: 20,
                                    color: Colors.white,
                                ),
                            ],
                        ),
                    ),
                ),
            ],
        );
    }
}