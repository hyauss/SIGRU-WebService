import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Paddings/AppPaddings.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/BackgroundPillComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';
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
                        Row(
                          spacing: 90,
                          children: [
                            optionalField(
                              title: "Apelido",
                              value: occurrence?.apelido.label,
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
                              title: "Nome do solicitante",
                              value: occurrence?.nomeSolicitante,
                              builder: ({required title, required value}) =>
                                  TitleAndSubComponent(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Registrada em",
                              value: occurrence?.registradaEm?.toIso8601String(),
                              builder: ({required title, required value}) =>
                                  TitleAndSubComponent(
                                title: title,
                                value: value,
                              ),
                            ),
                            optionalField(
                              title: "Status",
                              value: occurrence?.nomeSolicitante,
                              builder: ({required title, required value}) =>
                                  TitleAndSubComponent(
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
                            Title2AndSub2Component(title: "Número", value: "value"),
                            Title2AndSub2Component(title: "Avenida próxima conhecida", value: "value"),
                            Title2AndSub2Component(title: "Ponto de referência do local", value: "value"),
                            Title2AndSub2Component(title: "Município", value: "value"),
                          ],
                        ),
                        Row(
                          spacing: 46,
                          children: [
                            Title2AndSub2Component(title: "Descrição da ocorrência", value: "value"),
                            Title2AndSub2Component(title: "Gravidade", value: "value"),
                            Title2AndSub2Component(title: "Ambulância designada pelo MR", value: "value"),
                            Title2AndSub2Component(title: "Ambulância empenhada pelo RO", value: "value"),
                          ],
                        ),
                        SizedBox(height: 50,),
                        TitleComponent(title: "Dados do paciente"),
                        Row(
                          spacing: 46,
                          children: [
                            Title2AndSub2Component(title: "Como está a fala do paciente?", value: "value"),
                            Title2AndSub2Component(title: "Mexe os braços?", value: "value"),
                            Title2AndSub2Component(title: "Pele quente ou fria?", value: "value"),
                            Title2AndSub2Component(title: "Está sangrando?", value: "value"),
                          ],
                        ),
                        SizedBox(height: 40,),
                        TitleComponent(title: "Perguntas específicas"),
                        Row(
                          spacing: 46,
                          children: [
                            Title2AndSub2Component(title: "adsa", value: "value"),
                            Title2AndSub2Component(title: "adsa", value: "value"),
                            Title2AndSub2Component(title: "adsa", value: "value"),
                          ],
                        ),
                        SizedBox(height: 59,),
                          TitleComponent(title: "Observações"),
                          Text("data")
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
}
