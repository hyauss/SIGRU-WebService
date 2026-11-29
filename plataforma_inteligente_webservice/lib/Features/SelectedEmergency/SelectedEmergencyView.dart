import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Helpers/OptionalField.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Header/SigruHeader.dart';

import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/SelectedEmergencyViewModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/BackgroundPillComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/TitleAndStatus.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/TitleAndSubComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/EmergenciaAssociadaSection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/DadosOcorrenciaSection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/DadosPacienteSection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/PerguntasEspecificasSection.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/Components/DadosSamuSection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/DadosHospitalSection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/ObservacoesSection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/DadosCancelamentoSection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/DadosDesistenciaSection.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/DadosAtendimentoSection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/DadosAbandonoCenaSection.dart';

class SelectedEmergencyView extends StatefulWidget {
    final String id;

    const SelectedEmergencyView({
        super.key,
        required this.id,
    });

    @override
    State<SelectedEmergencyView> createState() =>
        _SelectedEmergencyViewState();
}

class _SelectedEmergencyViewState extends State<SelectedEmergencyView> {
    @override
    void initState() {
        super.initState();

        WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;

            final viewModel = context.read<SelectedEmergencyViewModel>();

            viewModel.getEmergencyById(widget.id);
            viewModel.getCobrancas(widget.id);
            viewModel.getDesistencia(widget.id);
        });
    }

    @override
    Widget build(BuildContext context) {
        final selectedEmergencyViewModel =
            context.watch<SelectedEmergencyViewModel>();

        final occurrence = selectedEmergencyViewModel.occurrence;

        final tipo = occurrence?.tipoLigacao.label.toLowerCase() ?? '';

        final atendidoPorOutroOrgao = occurrence?.status == StatusEmergencia.atendidoPorOutroOrgao;

        final possuiEmergenciaAssociada =
            tipo.contains('cobrança') ||
            tipo.contains('cobranca') ||
            tipo.contains('desistência') ||
            tipo.contains('desistencia');

        return Scaffold(
            backgroundColor: AppColors.backgroundWhenPill,
            body: SafeArea(
                child: Column(
                    children: [
                        SigruHeader(),

                        Expanded(
                            child: SingleChildScrollView(
                                child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: 16,
                                        bottom: 32,
                                    ),
                                    child: Center(
                                        child: SizedBox(
                                            width: MediaQuery.of(context).size.width * 0.95,
                                            child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                                children: [
                                                    Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                        children: [
                                                            TextButton.icon(
                                                                onPressed: () => Navigator.of(context).maybePop(),
                                                                icon: const Icon(
                                                                    Icons.arrow_back,
                                                                    size: 24,
                                                                ),
                                                                label: const Text(
                                                                    'Voltar',
                                                                    style: TextStyle(
                                                                        fontFamily: 'Inter',
                                                                        fontSize: 18,
                                                                        fontWeight: FontWeight.w600,
                                                                        decoration: TextDecoration.underline,
                                                                        decorationColor: Color(0xFF2D418C),
                                                                    ),
                                                                ),
                                                                style: TextButton.styleFrom(
                                                                    foregroundColor: const Color(0xFF2D418C),
                                                                    padding: EdgeInsets.zero,
                                                                ),
                                                            ),

                                                            Text(
                                                                'Número da emergência: ${occurrence?.numeroEmergencia ?? '-'}',
                                                                style: const TextStyle(
                                                                    fontFamily: 'Inter',
                                                                    fontSize: 20,
                                                                    fontWeight: FontWeight.w500,
                                                                    height: 1.2,
                                                                    color: Color(0xFF000000),
                                                                ),
                                                            ),
                                                        ],
                                                    ),

                                                    const SizedBox(height: 20),

                                                    BackgroundPillComponent(
                                                        child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.stretch,
                                                            mainAxisSize: MainAxisSize.min,
                                                            children: [
                                                                Row(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: [
                                                                        Expanded(
                                                                            flex: 2,
                                                                            child: optionalField(
                                                                                title: "Apelido",
                                                                                value: occurrence?.apelido?.label ?? '-',
                                                                                builder: ({required title, required value}) =>
                                                                                    TitleAndSubComponent(
                                                                                        title: title,
                                                                                        value: value,
                                                                                    ),
                                                                            ) ?? const SizedBox.shrink(),
                                                                        ),

                                                                        const SizedBox(width: 24),

                                                                        Expanded(
                                                                            flex: 1,
                                                                            child: optionalField(
                                                                                title: "Tipo da ligação",
                                                                                value: occurrence?.tipoLigacao.label,
                                                                                builder: ({required title, required value}) =>
                                                                                    TitleAndSubComponent(
                                                                                        title: title,
                                                                                        value: value,
                                                                                    ),
                                                                            ) ?? const SizedBox.shrink(),
                                                                        ),

                                                                        const SizedBox(width: 24),

                                                                        Expanded(
                                                                            flex: 1,
                                                                            child: optionalField(
                                                                                title: "Registrada em",
                                                                                value: occurrence?.registradaEm != null
                                                                                    ? formatarData(occurrence!.registradaEm!)
                                                                                    : null,
                                                                                builder: ({required title, required value}) =>
                                                                                    TitleAndSubComponent(
                                                                                        title: title,
                                                                                        value: value,
                                                                                    ),
                                                                            ) ?? const SizedBox.shrink(),
                                                                        ),

                                                                        const SizedBox(width: 24),

                                                                        Expanded(
                                                                            flex: 1,
                                                                            child: optionalField(
                                                                                title: "Finalizada em",
                                                                                value: occurrence?.finalizadaEm != null
                                                                                    ? formatarData(occurrence!.finalizadaEm!)
                                                                                    : null,
                                                                                builder: ({required title, required value}) =>
                                                                                    TitleAndSubComponent(
                                                                                        title: title,
                                                                                        value: value,
                                                                                    ),
                                                                            ) ?? const SizedBox.shrink(),
                                                                        ),

                                                                        const SizedBox(width: 24),

                                                                        Expanded(
                                                                            flex: 1,
                                                                            child: optionalField(
                                                                                title: "Status",
                                                                                value: occurrence?.status?.label,
                                                                            builder: ({required title, required value}) =>
                                                                                    TitleAndStatus(
                                                                                        title: title,
                                                                                        value: value,
                                                                                    ),
                                                                            ) ?? const SizedBox.shrink(),
                                                                        ),
                                                                    ],
                                                                ),

                                                                if (occurrence != null) ...[
                                                                    if (occurrence.status == StatusEmergencia.cancelado)
                                                                        DadosCancelamentoSection(
                                                                            occurrence: occurrence,
                                                                        ),
                                                                    
                                                                    if (occurrence.status == StatusEmergencia.abandonoCena)
                                                                        DadosAbandonoCenaSection(occurrence: occurrence),

                                                                    DadosOcorrenciaSection(
                                                                        occurrence: occurrence,
                                                                    ),

                                                                    DadosPacienteSection(
                                                                        occurrence: occurrence,
                                                                    ),

                                                                    PerguntasEspecificasSection(
                                                                        occurrence: occurrence,
                                                                    ),

                                                                    const SizedBox(height: 40),

                                                                    if (atendidoPorOutroOrgao)
                                                                        DadosAtendimentoSection(
                                                                            occurrence: occurrence,
                                                                        ),

                                                                    const SizedBox(height: 40),

                                                                    if (occurrence.victims != null)
                                                                        DadosSamuSection(
                                                                            victims: occurrence.victims!,
                                                                        ),

                                                                    DadosHospitalSection(
                                                                        occurrence: occurrence,
                                                                    ),
                                                                    if (possuiEmergenciaAssociada && occurrence.ocorrenciaAssociadaId != null && selectedEmergencyViewModel.emergenciaAssociada != null)
                                                                        EmergenciaAssociadaSection(
                                                                            emergenciaAssociada:
                                                                                selectedEmergencyViewModel.emergenciaAssociada!,
                                                                            onAcessarEmergencia: () {
                                                                                Navigator.push(
                                                                                    context,
                                                                                    MaterialPageRoute(
                                                                                        builder: (_) => ChangeNotifierProvider(
                                                                                            create: (_) => SelectedEmergencyViewModel(
                                                                                                selectedEmergencyViewModel.selectedEmergencyService,
                                                                                            ),
                                                                                            child: SelectedEmergencyView(
                                                                                                id: occurrence.ocorrenciaAssociadaId!,
                                                                                            ),
                                                                                        ),
                                                                                    ),
                                                                                );
                                                                            },
                                                                        ),

                                                                    ObservacoesSection(
                                                                        occurrence: occurrence,
                                                                        cobrancas: selectedEmergencyViewModel.cobrancas,
                                                                        onAbrirEmergencia: (id) {
                                                                            Navigator.push(
                                                                                context,
                                                                                MaterialPageRoute(
                                                                                    builder: (_) => ChangeNotifierProvider(
                                                                                        create: (_) => SelectedEmergencyViewModel(
                                                                                            selectedEmergencyViewModel.selectedEmergencyService,
                                                                                        ),
                                                                                        child: SelectedEmergencyView(
                                                                                            id: id,
                                                                                        ),
                                                                                    ),
                                                                                ),
                                                                            );
                                                                        },
                                                                    ),
                                                                    if (occurrence.status == StatusEmergencia.desistencia && selectedEmergencyViewModel.desistencia != null)
                                                                        DadosDesistenciaSection(
                                                                            motivo: occurrence.motivoDesistencia,
                                                                            dataSolicitacao:
                                                                                selectedEmergencyViewModel.desistencia!.registradaEm,
                                                                            onAbrirSolicitacao: () {
                                                                                final solicitacao = selectedEmergencyViewModel.desistencia!;

                                                                                if (solicitacao.id == null) return;

                                                                                Navigator.push(
                                                                                    context,
                                                                                    MaterialPageRoute(
                                                                                        builder: (_) => ChangeNotifierProvider(
                                                                                            create: (_) => SelectedEmergencyViewModel(
                                                                                                selectedEmergencyViewModel.selectedEmergencyService,
                                                                                            ),
                                                                                            child: SelectedEmergencyView(
                                                                                                id: solicitacao.id!,
                                                                                            ),
                                                                                        ),
                                                                                    ),
                                                                                );
                                                                            },
                                                                        ),
                                                                ],
                                                            ],
                                                        ),
                                                    ),
                                                ],
                                            ),
                                        ),
                                    ),
                                ),
                            ),
                        ),
                    ],
                ),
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