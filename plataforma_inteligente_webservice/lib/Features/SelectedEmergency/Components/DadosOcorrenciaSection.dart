import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergencySection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';

class DadosOcorrenciaSection extends StatelessWidget {
    final NovaEmergenciaModel occurrence;

    const DadosOcorrenciaSection({
        super.key,
        required this.occurrence,
    });

    @override
    Widget build(BuildContext context) {
        final transporteImediato = [
            'Hospital (Vaga Normal)',
            'Hospital (Vaga Zero)',
        ].contains(occurrence.tipoConclusaoFormatado);

        final pacientesDeslocados = (occurrence.victims ?? [])
            .asMap()
            .entries
            .where((entry) => entry.value.needsHospital)
            .map((entry) {
                final nome = entry.value.name?.trim();

                return nome != null && nome.isNotEmpty
                    ? nome
                    : 'Paciente ${entry.key + 1}';
            })
            .toList();
        return EmergencySection(
            title: "Dados da ocorrência",
            columns: 4,
            children: [
                optionalField(
                    title: "Nome do solicitante",
                    value: occurrence.nomeSolicitante,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Telefone do solicitante",
                    value: occurrence.telefoneSolicitante,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Município",
                    value: occurrence.municipio,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Bairro",
                    value: occurrence.bairro,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Logradouro",
                    value: occurrence.logradouro,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Número",
                    value: occurrence.numeroEndereco,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Avenida próxima conhecida",
                    value: occurrence.avenidaProximaConhecida,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Ponto de referência da avenida para chegar no endereço",
                    value: occurrence.pontoReferenciaAvenida,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Ponto de referência do local",
                    value: occurrence.pontoReferenciaLocal,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Descrição da ocorrência",
                    value: occurrence.descricaoOcorrencia,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "3S detectado",
                    value: occurrence.tresSFormatado,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                if (occurrence.tipoLigacao == TipoLigacao.amvImv)
                    optionalField(
                        title: 'Quantidade de vítimas',
                        value: occurrence.quantidadeVitimas?.toString(),
                        builder: ({required title, required value}) =>
                            Title2AndSub2Component(
                                title: title,
                                value: value,
                            ),
                    ),
                optionalField(
                    title: "Gravidade",
                    value: occurrence.gravidade,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Ambulância designada pelo MR",
                    value: occurrence.ambulanciaDesignadaMR,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Ambulância empenhada pelo RO",
                    value: occurrence.ambulanciaEmpenhadaRO,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                optionalField(
                    title: "Conduta definida pelo MR",
                    value: occurrence.tipoConclusaoFormatado,
                    builder: ({required title, required value}) =>
                        Title2AndSub2Component(
                            title: title,
                            value: value,
                        ),
                ),
                if (transporteImediato && pacientesDeslocados.isNotEmpty)
                    Title2AndSub2Component(
                        title: 'Pacientes deslocados',
                        value: pacientesDeslocados.join('\n'),
                    ),
            ].whereType<Widget>().toList(),
        );
    }
}