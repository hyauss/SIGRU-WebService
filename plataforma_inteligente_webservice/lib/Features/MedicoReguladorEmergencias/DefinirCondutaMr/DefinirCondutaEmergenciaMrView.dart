import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Buttons/ActionFormButton.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/DropDown/DropDownComponent.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Header/SigruHeader.dart';

import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/DefinirCondutaMrViewModel.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/RegularEmergenciaMr/Components/DadosOcorrenciaMrSection.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/RegularEmergenciaMr/Components/DadosPacienteMrSection.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/RegularEmergenciaMr/Components/PerguntasEspecificasMrSection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/BackgroundPillComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/TitleAndSubComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/Components/DadosSamuSection.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/Components/SelecionarPacientesTransporteMr.dart';

class DefinirCondutaEmergenciaMrView extends StatefulWidget {
    final String id;

    const DefinirCondutaEmergenciaMrView({
        super.key,
        required this.id,
    });

    @override
    State<DefinirCondutaEmergenciaMrView> createState() =>
        _DefinirCondutaEmergenciaMrViewState();
}

class _DefinirCondutaEmergenciaMrViewState
    extends State<DefinirCondutaEmergenciaMrView> {

    @override
    void initState() {
        super.initState();

        WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;

            final viewModel = context.read<DefinirCondutaMrViewModel>();

            viewModel.carregarEmergencia(widget.id);
            viewModel.carregarHospitais();
        });
    }

    String formatarData(DateTime? data) {
        if (data == null) return '-';

        final dia = data.day.toString().padLeft(2, '0');
        final mes = data.month.toString().padLeft(2, '0');
        final hora = data.hour.toString().padLeft(2, '0');
        final minuto = data.minute.toString().padLeft(2, '0');

        return '$dia/$mes/${data.year} às $hora:$minuto';
    }

    @override
    Widget build(BuildContext context) {
        final viewModel = context.watch<DefinirCondutaMrViewModel>();
        final occurrence = viewModel.occurrence;

        return Scaffold(
            backgroundColor: AppColors.backgroundWhenPill,
            body: SafeArea(
                child: Column(
                    children: [
                        // Header global
                        SigruHeader(),

                        Expanded(
                            child: SingleChildScrollView(
                                child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: 16,
                                        left: 24,
                                        right: 24,
                                        bottom: 24,
                                    ),
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        children: [
                                            // Botão Voltar e número da emergência
                                            Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                    TextButton.icon(
                                                        onPressed: () =>
                                                            Navigator.of(context).maybePop(),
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
                                                            fontSize: 14,
                                                            fontWeight: FontWeight.w500,
                                                            height: 1.2,
                                                            color: Color(0xFF000000),
                                                        ),
                                                    ),
                                                ],
                                            ),

                                            const SizedBox(height: 20),

                                            BackgroundPillComponent(
                                                child: viewModel.isLoading
                                                    ? const Center(
                                                        child: CircularProgressIndicator(),
                                                    )
                                                    : occurrence == null
                                                        ? Center(
                                                            child: Text(
                                                                viewModel.error ??
                                                                    'Emergência não encontrada',
                                                            ),
                                                        )
                                                        : Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                                // Título e botão Definir
                                                                Row(
                                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                                    children: [
                                                                        const Text(
                                                                            'Definir Conduta',
                                                                            style: TextStyle(
                                                                                fontFamily: 'Inter',
                                                                                fontSize: 30,
                                                                                fontWeight: FontWeight.w600,
                                                                            ),
                                                                        ),

                                                                        ActionFormButton(
                                                                            label: viewModel.isDefinindo
                                                                                ? 'Definindo...'
                                                                                : 'Definir',
                                                                            backgroundColor: const Color(0xFF354A9F),
                                                                            foregroundColor: Colors.white,
                                                                            onPressed: viewModel.isDefinindo
                                                                                ? null
                                                                                : () async {
                                                                                    final sucesso = await viewModel
                                                                                        .definirCondutaEmergencia(widget.id);

                                                                                    if (!context.mounted) return;

                                                                                    if (sucesso) {
                                                                                        ScaffoldMessenger.of(context)
                                                                                            .showSnackBar(
                                                                                                const SnackBar(
                                                                                                    content: Text(
                                                                                                        'Conduta definida com sucesso.',
                                                                                                    ),
                                                                                                ),
                                                                                            );

                                                                                        Navigator.pop(context, true);
                                                                                    } else {
                                                                                        ScaffoldMessenger.of(context)
                                                                                            .showSnackBar(
                                                                                                SnackBar(
                                                                                                    content: Text(
                                                                                                        viewModel.error ??
                                                                                                            'Não foi possível definir a conduta.',
                                                                                                    ),
                                                                                                ),
                                                                                            );
                                                                                    }
                                                                                },
                                                                        ),
                                                                    ],
                                                                ),

                                                                const SizedBox(height: 32),

                                                                // Controles de conduta, hospital e pacientes
                                                                SingleChildScrollView(
                                                                    scrollDirection: Axis.horizontal,
                                                                    child: Row(
                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                        children: [
                                                                            Container(
                                                                                padding: const EdgeInsets.all(16),
                                                                                decoration: BoxDecoration(
                                                                                    color: const Color(0xFFDFDFDF),
                                                                                    borderRadius: BorderRadius.circular(8),
                                                                                ),
                                                                                child: SizedBox(
                                                                                    width: 300,
                                                                                    child: DropDownComponent<String>(
                                                                                        label: 'Qual conduta deve ser adotada?',
                                                                                        items: viewModel.condutas,
                                                                                        itemLabel: (item) => item,
                                                                                        value: viewModel.condutaSelecionada,
                                                                                        onChanged: viewModel.alterarConduta,
                                                                                    ),
                                                                                ),
                                                                            ),

                                                                            if (viewModel.precisaSelecionarHospital) ...[
                                                                                const SizedBox(width: 24),
                                                                                Container(
                                                                                    padding: const EdgeInsets.all(16),
                                                                                    decoration: BoxDecoration(
                                                                                        color: const Color(0xFFDFDFDF),
                                                                                        borderRadius: BorderRadius.circular(8),
                                                                                    ),
                                                                                    child: SizedBox(
                                                                                        width: 260,
                                                                                        child: Column(
                                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                                            children: [
                                                                                                DropDownComponent<String>(
                                                                                                    label: 'Hospital*',
                                                                                                    items: viewModel.hospitais
                                                                                                        .map((hospital) => hospital.id)
                                                                                                        .toList(),
                                                                                                    itemLabel: (id) => viewModel.hospitais
                                                                                                        .firstWhere((hospital) => hospital.id == id)
                                                                                                        .nome,
                                                                                                    value: viewModel.hospitalSelecionado,
                                                                                                    onChanged: viewModel.isLoadingHospitais
                                                                                                        ? null
                                                                                                        : viewModel.alterarHospital,
                                                                                                ),
                                                                                                if (viewModel.isLoadingHospitais)
                                                                                                    const Padding(
                                                                                                        padding: EdgeInsets.only(top: 8),
                                                                                                        child: LinearProgressIndicator(),
                                                                                                    ),
                                                                                                if (viewModel.erroHospitais != null)
                                                                                                    Padding(
                                                                                                        padding: const EdgeInsets.only(top: 8),
                                                                                                        child: Text(
                                                                                                            viewModel.erroHospitais!,
                                                                                                            style: const TextStyle(color: Colors.red),
                                                                                                        ),
                                                                                                    ),
                                                                                            ],
                                                                                        ),
                                                                                    ),
                                                                                ),
                                                                            ],

                                                                            if (viewModel.precisaSelecionarPacientes) ...[
                                                                                const SizedBox(width: 24),
                                                                                Container(
                                                                                    width: 340,
                                                                                    padding: const EdgeInsets.all(16),
                                                                                    decoration: BoxDecoration(
                                                                                        color: const Color(0xFFDFDFDF),
                                                                                        borderRadius: BorderRadius.circular(8),
                                                                                    ),
                                                                                    child: SelecionarPacientesTransporteMr(
                                                                                        viewModel: viewModel,
                                                                                    ),
                                                                                ),
                                                                            ],
                                                                        ],
                                                                    ),
                                                                ),

                                                                const SizedBox(height: 32),

                                                                // Informações da emergência, abaixo dos controles
                                                                SingleChildScrollView(
                                                                    scrollDirection: Axis.horizontal,
                                                                    child: Row(
                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                        children: [
                                                                            TitleAndSubComponent(
                                                                                title: 'Apelido',
                                                                                value: occurrence.apelido?.label ?? '-',
                                                                            ),
                                                                            const SizedBox(width: 40),
                                                                            TitleAndSubComponent(
                                                                                title: 'Tipo da ligação',
                                                                                value: occurrence.tipoLigacao.label,
                                                                            ),
                                                                            const SizedBox(width: 40),
                                                                            TitleAndSubComponent(
                                                                                title: 'Registrada em',
                                                                                value: formatarData(occurrence.registradaEm),
                                                                            ),
                                                                        ],
                                                                    ),
                                                                ),

                                                                const SizedBox(height: 40),

                                                                // Dados da ocorrência
                                                                DadosOcorrenciaMrSection(
                                                                    occurrence: occurrence,
                                                                ),

                                                                const SizedBox(height: 40),

                                                                // Dados do paciente
                                                                DadosPacienteMrSection(
                                                                    occurrence: occurrence,
                                                                ),

                                                                const SizedBox(height: 40),

                                                                // Perguntas específicas
                                                                PerguntasEspecificasMrSection(
                                                                    occurrence: occurrence,
                                                                ),

                                                                if (occurrence.temDadosSamu) ...[
                                                                    const SizedBox(height: 40),

                                                                    DadosSamuSection(
                                                                        victims: occurrence.victims!,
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
                    ],
                ),
            ),
        );
    }
}