import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Paddings/AppPaddings.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/BackgroundPillComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Title2AndSub2Component.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/TitleAndSubComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/TitleComponent.dart';

class SelectedEmergencyView extends StatefulWidget {
  const SelectedEmergencyView({super.key});

  @override
  State<SelectedEmergencyView> createState() => _SelectedEmergencyViewState();
}

class _SelectedEmergencyViewState extends State<SelectedEmergencyView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhenPill,
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(top: AppPaddings.headerPadding),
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
                            TitleAndSubComponent(title: "Apelido", value: "asdsa"),
                            TitleAndSubComponent(title: "Tipo da ligação", value: "asdsa"),
                            TitleAndSubComponent(title: "Registrada em", value: "asdsa"),
                            TitleAndSubComponent(title: "Status", value: "asdsa"),
                          ],
                        ),
                        SizedBox(height: 44,),
                          TitleComponent(title: "Dados da ocorrência"),
                        Row(
                          spacing: 46,
                          children: [
                            Title2AndSub2Component(title: "Nome do solicitante", value: "value"),
                            Title2AndSub2Component(title: "Telefone do solicitante", value: "value"),
                            Title2AndSub2Component(title: "Município", value: "value"),
                            Title2AndSub2Component(title: "Logradouro", value: "value"),
                          ],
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
