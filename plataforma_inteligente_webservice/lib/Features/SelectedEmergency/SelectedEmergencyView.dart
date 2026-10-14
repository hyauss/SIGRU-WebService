import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Paddings/AppPaddings.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/BackgroundPillComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/SamuPatientExpansionTile.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/TitleAndStatus.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/TitleAndSubComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/TitleComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyViewModel.dart';
import 'package:provider/provider.dart';

class SelectedEmergencyView extends StatefulWidget {
  final String id;
  const SelectedEmergencyView({super.key, required this.id});

  @override
  State<SelectedEmergencyView> createState() => _SelectedEmergencyViewState();
}

class _SelectedEmergencyViewState extends State<SelectedEmergencyView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SelectedEmergencyViewModel>().getEmergencyById(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedEmergencyViewModel = context.watch<SelectedEmergencyViewModel>();
    final occurrence = selectedEmergencyViewModel.occurrence;
    return Scaffold(
      backgroundColor: AppColors.backgroundWhenPill,
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: AppPaddings.headerPadding),
            child: Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.95,
                height: MediaQuery.of(context).size.height * 0.85,
                child: BackgroundPillComponent(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Wrap(
                          spacing: 90,
                          runSpacing: 20,
                          children: [
                            optionalField(
                              title: "Apelido",
                              value: occurrence?.apelido?.label ?? '-',
                              builder: ({required title, required value}) =>
                                  TitleAndSubComponent(
                                title: "Apelido",
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Tipo da ligação",
                              value: occurrence?.tipoLigacao.label,
                              builder: ({required title, required value}) =>
                                  TitleAndSubComponent(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Registrada em",
                              value: occurrence?.registradaEm != null
                                ? formatarData(occurrence!.registradaEm!)
                                : null,
                              builder: ({required title, required value}) =>
                                TitleAndSubComponent(
                                  title: title,
                                  value: value,
                                ),
                            ),
                            optionalField(
                              title: "Finalizada em",
                              value: occurrence?.finalizadaEm != null
                                ? formatarData(occurrence!.finalizadaEm!)
                                : null,
                              builder: ({required title, required value}) =>
                                TitleAndSubComponent(
                                    title: title,
                                    value: value,
                                ),
                            ),
                            optionalField(
                              title: "Status",
                              value: occurrence?.status?.label,
                              builder: ({required title, required value}) =>
                                  TitleAndStatus(
                                title: title,
                                value: value,
                              ),
                            ),
                          ].whereType<Widget>().toList(),
                        ),
                        SizedBox(height: 44,),
                          TitleComponent(title: "Dados da ocorrência"),
                        Row(
                          spacing: 46,
                          children: [
                            optionalField(
                              title: "Nome do solicitante",
                              value: occurrence?.nomeSolicitante,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Telefone do solicitante",
                              value: occurrence?.telefoneSolicitante,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Município",
                              value: occurrence?.municipio,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Logradouro",
                              value: occurrence?.logradouro,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                          ].whereType<Widget>().toList(),
                        ),
                        Row(
                          spacing: 46,
                          children: [
                            optionalField(
                              title: "Número",
                              value: occurrence?.numeroEndereco,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Avenida próxima conhecida",
                              value: occurrence?.avenidaProximaConhecida,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Ponto de referência do local",
                              value: occurrence?.pontoReferenciaLocal,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Bairro",
                              value: occurrence?.bairro,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                          ].whereType<Widget>().toList(),
                        ),
                        Row(
                          spacing: 46,
                          children: [
                            optionalField(
                              title: "Descrição da ocorrência",
                              value: occurrence?.descricaoOcorrencia,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Gravidade",
                              value: occurrence?.gravidadeCalculada ?? occurrence?.gravidade,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Ambulância designada pelo MR",
                              value: occurrence?.ambulanciaDesignadaMR,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Ambulância empenhada pelo RO",
                              value: occurrence?.ambulanciaEmpenhadaRO,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                          ].whereType<Widget>().toList(),
                        ),
                        const SizedBox(height: 50),
                        const TitleComponent(title: "Dados do paciente"),
                        Wrap(
                          spacing: 46,
                          runSpacing: 20,
                          children: [
                            optionalField(
                              title: "Como está a fala do paciente?",
                              value: occurrence?.falaDoPaciente,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Consegue falar?",
                              value: occurrence?.consegueFalar,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Mexe os braços?",
                              value: occurrence?.mexeOsBracos,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Mexe as pernas?",
                              value: occurrence?.mexeAsPernas,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Pele quente ou fria?",
                              value: occurrence?.peleQuenteOuFria,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Cor da pele normal?",
                              value: occurrence?.corPeleNormal,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Está sangrando?",
                              value: occurrence?.estaSangrando,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Quanto/Onde sangrando?",
                              value: occurrence?.quantoOndeSangrando,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Respiração do paciente",
                              value: occurrence?.respiracaoPaciente,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Está com falta de ar?",
                              value: occurrence?.estaComFaltaDeAr,
                              builder: ({required title, required value}) =>
                                  Title2AndSub2Component(
                                title: title,
                                value: value,
                              ),
                            ),
                          ].whereType<Widget>().toList(),
                        ),
                        const SizedBox(height: 40),
                        const TitleComponent(title: "Dados coletados pelo samu"),
                        const SizedBox(height: 16),
                        if (occurrence != null && occurrence.temDadosSamu) ...[
                          Wrap(
                            spacing: 46,
                            runSpacing: 20,
                            children: [
                              optionalField(
                                title: "Hospital encaminhado",
                                value: occurrence.hospitalEncaminhado,
                                builder: ({required title, required value}) =>
                                    Title2AndSub2Component(
                                  title: title,
                                  value: value,
                                ),
                              ),
                              optionalField(
                                title: "Localização do hospital",
                                value: occurrence.localizacaoHospital,
                                builder: ({required title, required value}) =>
                                    Title2AndSub2Component(
                                  title: title,
                                  value: value,
                                ),
                              ),
                              optionalField(
                                title: "Desfecho do atendimento",
                                value: occurrence.tipoConclusaoFormatado,
                                builder: ({required title, required value}) =>
                                    Title2AndSub2Component(
                                  title: title,
                                  value: value,
                                ),
                              ),
                              optionalField(
                                title: "Incapacidade reportada",
                                value: occurrence.motivoIncapacidade,
                                builder: ({required title, required value}) =>
                                    Title2AndSub2Component(
                                  title: title,
                                  value: value,
                                ),
                              ),
                              optionalField(
                                title: "Observações da equipe SAMU",
                                value: occurrence.observacoesSamu,
                                builder: ({required title, required value}) =>
                                    Title2AndSub2Component(
                                  title: title,
                                  value: value,
                                ),
                              ),
                            ].whereType<Widget>().toList(),
                          ),
                          if (occurrence.victims != null && occurrence.victims!.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            ...occurrence.victims!.asMap().entries.map(
                              (entry) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: SamuPatientExpansionTile(
                                  index: entry.key,
                                  patient: entry.value,
                                ),
                              ),
                            ),
                          ] else ...[
                            const SizedBox(height: 8),
                            const Text(
                              "Nenhum paciente cadastrado pela equipe móvel até o momento.",
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13,
                                color: Color(0xFF6B7280),
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ] else ...[
                          const Text(
                            "Nenhum dado clínico coletado pela equipe de atendimento móvel (SAMU) até o momento.",
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              color: Color(0xFF6B7280),
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                        SizedBox(height: 40,),
                        TitleComponent(title: "Perguntas específicas"),
                        Wrap(
                          spacing: 46,
                          runSpacing: 20,
                          children: (occurrence?.perguntasEspecificas?.toMap() ?? {})
                              .entries
                              .map(
                                (pergunta) => optionalField(
                                  title: pergunta.key,
                                  value: pergunta.value.toString(),
                                  builder: ({required title, required value}) =>
                                      Title2AndSub2Component(
                                    title: title,
                                    value: value,
                                  ),
                                ),
                              )
                              .whereType<Widget>()
                              .toList(),
                        ),
                        SizedBox(height: 59,),
                          TitleComponent(title: "Observações"),
                          Text(occurrence?.queixasAdicionais ?? "Não")
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String formatarData(DateTime data) {
    final dia = data.day.toString().padLeft(2, '0');
    final mes = data.month.toString().padLeft(2, '0');
    final ano = data.year;
    final hora = data.hour.toString().padLeft(2, '0');
    final minuto = data.minute.toString().padLeft(2, '0');

    return '$dia/$mes/$ano às $hora:$minuto';
  }
}
