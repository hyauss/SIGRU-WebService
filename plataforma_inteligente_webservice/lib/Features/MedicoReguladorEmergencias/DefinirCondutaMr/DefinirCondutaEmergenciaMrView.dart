import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Buttons/ActionFormButton.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/DropDown/DropDownComponent.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Paddings/AppPaddings.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/DefinirCondutaMr/DefinirCondutaMrViewModel.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/RegularEmergenciaMr/Components/DadosOcorrenciaMrSection.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/RegularEmergenciaMr/Components/DadosPacienteMrSection.dart';
import 'package:plataforma_inteligente_webservice/Features/MedicoReguladorEmergencias/RegularEmergenciaMr/Components/PerguntasEspecificasMrSection.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/BackgroundPillComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/TitleAndSubComponent.dart';
import 'package:provider/provider.dart';

class DefinirCondutaEmergenciaMrView extends StatefulWidget {
  final String id;

  const DefinirCondutaEmergenciaMrView({super.key, required this.id});

  @override
  State<DefinirCondutaEmergenciaMrView> createState() =>
      _DefinirCondutaEmergenciaMrViewState();
}

class _DefinirCondutaEmergenciaMrViewState extends State<DefinirCondutaEmergenciaMrView> {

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
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: AppPaddings.headerPadding,
            left: 24,
            right: 24,
            bottom: 24,
          ),
          child: BackgroundPillComponent(
            child:
                viewModel.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : occurrence == null
                    ? const Center(child: Text('Emergência não encontrada'))
                    : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                              label: "Definir",
                              backgroundColor: const Color(0xFF354A9F),
                              foregroundColor: Colors.white,
                              onPressed:
                                  viewModel.isDefinindo
                                      ? null
                                      : () async {
                                        final sucesso = await viewModel
                                            .definirCondutaEmergencia(widget.id);

                                        if (!context.mounted) return;

                                        if (sucesso) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'Emergência regulada e encaminhada para despacho.',
                                              ),
                                            ),
                                          );

                                          Navigator.pop(context);
                                        } else {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                viewModel.error ??
                                                    'Não foi possível regular a emergência.',
                                              ),
                                            ),
                                          );
                                        }
                                      },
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

                              // Gravidade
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

                              // Hospital - exibido somente para transporte imediato
                              if (viewModel.precisaSelecionarHospital) ...[
                                  const SizedBox(width: 24),

                                  Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                          color: const Color(0xFFDFDFDF),
                                          borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: SizedBox(
                                          width: 200,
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
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        // DADOS DA OCORRÊNCIA
                        DadosOcorrenciaMrSection(occurrence: occurrence),

                        const SizedBox(height: 40),

                        // DADOS DO PACIENTE
                        DadosPacienteMrSection(occurrence: occurrence),

                        const SizedBox(height: 40),

                        // PERGUNTAS ESPECÍFICAS
                        PerguntasEspecificasMrSection(occurrence: occurrence),
                      ],
                    ),
          ),
        ),
      ),
    );
  }
}
