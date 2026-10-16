import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Paddings/AppPaddings.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Buttons/ActionFormButton.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/DropDown/DropDownComponent.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Modal/CancelamentoEmergenciaModal.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Header/SigruHeader.dart';

import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/BackgroundPillComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/TitleAndSubComponent.dart';

import 'RegularEmergenciaMrViewModel.dart';

import 'Components/DadosOcorrenciaMrSection.dart';
import 'Components/DadosPacienteMrSection.dart';
import 'Components/PerguntasEspecificasMrSection.dart';

class RegularEmergenciaMrView extends StatefulWidget {
    final String id;

    const RegularEmergenciaMrView({
        super.key,
        required this.id,
    });

    @override
    State<RegularEmergenciaMrView> createState() =>
        _RegularEmergenciaMrViewState();
}

class _RegularEmergenciaMrViewState extends State<RegularEmergenciaMrView> {
    @override
    void initState() {
        super.initState();

        WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;

            context
                .read<RegularEmergenciaMrViewModel>()
                .carregarEmergencia(widget.id);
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
        final viewModel = context.watch<RegularEmergenciaMrViewModel>();
        final occurrence = viewModel.occurrence;

        return Scaffold(
            backgroundColor: AppColors.backgroundWhenPill,
            body: SafeArea(
                child: Column(
                    children: [
                        SigruHeader(),

                        Expanded(
                            child: SingleChildScrollView(
                                child: Padding(
                                    padding: EdgeInsets.only(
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
                                                    : viewModel.error != null
                                                        ? Center(
                                                            child: Text(viewModel.error!),
                                                        )
                                                        : occurrence == null
                                                            ? const Center(
                                                                child: Text('Emergência não encontrada'),
                                                            )
                                                            : Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                    Row(
                                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                                        children: [
                                                                            const Text(
                                                                                'Regular emergência',
                                                                                style: TextStyle(
                                                                                    fontFamily: 'Inter',
                                                                                    fontSize: 30,
                                                                                    fontWeight: FontWeight.w600,
                                                                                ),
                                                                            ),

                                                                            Row(
                                                                                children: [
                                                                                    if (viewModel.podeExibirBotaoRegular) ...[
                                                                                        ActionFormButton(
                                                                                            label: viewModel.isRegulando
                                                                                                ? 'Regulando...'
                                                                                                : 'Regular',
                                                                                            backgroundColor: const Color(0xFF354A9F),
                                                                                            foregroundColor: Colors.white,
                                                                                            onPressed: viewModel.isRegulando
                                                                                                ? null
                                                                                                : () async {
                                                                                                    final sucesso = await viewModel.regularEmergencia(widget.id);

                                                                                                    if (!context.mounted) return;

                                                                                                    if (sucesso) {
                                                                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                                                                            const SnackBar(
                                                                                                                content: Text(
                                                                                                                    'Emergência regulada e encaminhada para despacho.',
                                                                                                                ),
                                                                                                            ),
                                                                                                        );

                                                                                                        Navigator.pop(context, true);
                                                                                                    } else {
                                                                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                                                                            SnackBar(
                                                                                                                content: Text(
                                                                                                                    viewModel.erroRegulacao ??
                                                                                                                        'Não foi possível regular a emergência.',
                                                                                                                ),
                                                                                                            ),
                                                                                                        );
                                                                                                    }
                                                                                                },
                                                                                        ),

                                                                                        const SizedBox(width: 60),
                                                                                    ],

                                                                                    ActionFormButton(
                                                                                        label: 'Cancelar',
                                                                                        backgroundColor: const Color(0xFFFF9D2E),
                                                                                        foregroundColor: Colors.black,
                                                                                        onPressed: () async {
                                                                                            final gravidade = viewModel.gravidadeSelecionada;

                                                                                            final apenasOrientacao =
                                                                                                gravidade == 'Verde' || gravidade == 'Azul';

                                                                                            const motivoOrientacao =
                                                                                                'Solicitante foi apenas orientado por baixa gravidade da emergência';

                                                                                            String? motivoConfirmado;

                                                                                            final cancelamentoConcluido = await showDialog<bool>(
                                                                                                context: context,
                                                                                                barrierDismissible: false,
                                                                                                builder: (dialogContext) {
                                                                                                    return CancelamentoEmergenciaModal(
                                                                                                        motivos: const [
                                                                                                            'Não confirmado',
                                                                                                            'Atendido por terceiros',
                                                                                                            motivoOrientacao,
                                                                                                            'Melhora no quadro',
                                                                                                        ],
                                                                                                        motivoInicial: apenasOrientacao
                                                                                                            ? motivoOrientacao
                                                                                                            : null,
                                                                                                        bloquearMotivo: apenasOrientacao,
                                                                                                        onConfirmar: (motivo, descricao) async {
                                                                                                            final sucesso = await viewModel.cancelarEmergencia(
                                                                                                                id: widget.id,
                                                                                                                motivo: motivo,
                                                                                                                descricao: descricao,
                                                                                                            );

                                                                                                            if (sucesso) {
                                                                                                                motivoConfirmado = motivo;
                                                                                                            }

                                                                                                            return sucesso;
                                                                                                        },
                                                                                                    );
                                                                                                },
                                                                                            );

                                                                                            if (!context.mounted) return;

                                                                                            if (cancelamentoConcluido == true) {
                                                                                                final apenasOrientacaoConfirmada =
                                                                                                    motivoConfirmado == motivoOrientacao;

                                                                                                ScaffoldMessenger.of(context).showSnackBar(
                                                                                                    SnackBar(
                                                                                                        content: Text(
                                                                                                            apenasOrientacaoConfirmada
                                                                                                                ? 'Emergência finalizada com orientação médica.'
                                                                                                                : 'Emergência cancelada com sucesso.',
                                                                                                        ),
                                                                                                    ),
                                                                                                );

                                                                                                Navigator.pop(context, true);
                                                                                            } else if (viewModel.erroCancelamento != null) {
                                                                                                ScaffoldMessenger.of(context).showSnackBar(
                                                                                                    SnackBar(
                                                                                                        content: Text(viewModel.erroCancelamento!),
                                                                                                    ),
                                                                                                );
                                                                                            }
                                                                                        },
                                                                                    ),
                                                                                ],
                                                                            ),
                                                                        ],
                                                                    ),

                                                                    const SizedBox(height: 32),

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

                                                                                const SizedBox(width: 40),

                                                                                Container(
                                                                                    padding: const EdgeInsets.all(16),
                                                                                    decoration: BoxDecoration(
                                                                                        color: const Color(0xFFDFDFDF),
                                                                                        borderRadius: BorderRadius.circular(8),
                                                                                    ),
                                                                                    child: SizedBox(
                                                                                        width: 150,
                                                                                        child: DropDownComponent<String>(
                                                                                            label: 'Gravidade*',
                                                                                            items: viewModel.gravidades,
                                                                                            itemLabel: (item) => item,
                                                                                            value: viewModel.gravidadeSelecionada,
                                                                                            onChanged: viewModel.alterarGravidade,
                                                                                        ),
                                                                                    ),
                                                                                ),

                                                                                if (viewModel.precisaSelecionarAmbulancia) ...[
                                                                                    const SizedBox(width: 24),

                                                                                    Container(
                                                                                        padding: const EdgeInsets.all(16),
                                                                                        decoration: BoxDecoration(
                                                                                            color: const Color(0xFFDFDFDF),
                                                                                            borderRadius: BorderRadius.circular(8),
                                                                                        ),
                                                                                        child: SizedBox(
                                                                                            width: 300,
                                                                                            child: DropDownComponent<String>(
                                                                                                label: 'Tipo da ambulância*',
                                                                                                items: viewModel.tiposAmbulancia,
                                                                                                itemLabel: (item) => item,
                                                                                                value: viewModel.tipoAmbulanciaSelecionada,
                                                                                                onChanged: viewModel.alterarTipoAmbulancia,
                                                                                            ),
                                                                                        ),
                                                                                    ),
                                                                                ],
                                                                            ],
                                                                        ),
                                                                    ),

                                                                    const SizedBox(height: 40),

                                                                    DadosOcorrenciaMrSection(
                                                                        occurrence: occurrence,
                                                                    ),

                                                                    const SizedBox(height: 40),

                                                                    DadosPacienteMrSection(
                                                                        occurrence: occurrence,
                                                                    ),

                                                                    const SizedBox(height: 40),

                                                                    PerguntasEspecificasMrSection(
                                                                        occurrence: occurrence,
                                                                    ),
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