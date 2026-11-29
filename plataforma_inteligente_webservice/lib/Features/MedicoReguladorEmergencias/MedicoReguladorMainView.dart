import 'package:flutter/material.dart';
// Componentes do Design System (Header, Tabs e Inputs)
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Header/SigruHeader.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Inputs/SearchInputField.dart';
// Modais
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Modal/RiscoRelatado.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Table/HistoricoTableWidget.dart';
// Tabelas do Design System
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Table/MedicoReguladorTableWidget.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Tabs/EmergencyTabsWidget.dart';
import 'package:provider/provider.dart';

// ViewModel e Models
import 'MedicoReguladorEmergenciaModel.dart';
import 'MedicoReguladorEmergencieService.dart';
import 'MedicoReguladorEmergencieViewModel.dart';

import '../HistoricoEmergencias/HistoricoEmergencieService.dart';
import '../HistoricoEmergencias/HistoricoEmergencieViewModel.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';

class MedicoReguladorMainView extends StatelessWidget {
  const MedicoReguladorMainView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const _MedicoReguladorMainContent();
  }
}

class _MedicoReguladorMainContent extends StatefulWidget {
  const _MedicoReguladorMainContent({Key? key}) : super(key: key);

  @override
  State<_MedicoReguladorMainContent> createState() =>
      __MedicoReguladorMainContentState();
}

class __MedicoReguladorMainContentState extends State<_MedicoReguladorMainContent> {

  late final HistoricoEmergencieViewModel _historicoViewModel;

  @override
  void initState() {
    super.initState();

    _historicoViewModel = HistoricoEmergencieViewModel(
      HistoricoEmergencieService(),
    );

    _historicoViewModel.addListener(_onHistoricoChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context
          .read<MedicoReguladorEmergencieViewModel>()
          .loadEmergencias();

      _historicoViewModel.loadHistorico();
    });
  }

  void _onHistoricoChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _historicoViewModel.removeListener(_onHistoricoChanged);
    _historicoViewModel.dispose();
    super.dispose();
  }

  EmergencyTab _activeTab = EmergencyTab.ativas;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<MedicoReguladorEmergencieViewModel>();

    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: Column(
        children: [
          // 1. Cabeçalho com suporte a Desconectar
          SigruHeader(),

          // 2. Conteúdo Principal
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 48,
                vertical: 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Abas e Campo de Busca
                  Row(
                    children: [
                      EmergencyTabsWidget(
                        activeTab: _activeTab,
                        onTabChanged: (tab) {
                          setState(() {
                            _activeTab = tab;
                          });

                          if (tab == EmergencyTab.historico) {
                            _historicoViewModel.loadHistorico();
                          }
                        },
                      ),
                      const Spacer(),
                      Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        clipBehavior: Clip.antiAlias,
                        child: SearchInputField(
                          onChanged: (value) {
                            if (_activeTab == EmergencyTab.ativas) {
                              context
                                  .read<MedicoReguladorEmergencieViewModel>()
                                  .filterSearch(value);
                            } else {
                              _historicoViewModel.filterSearch(value);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Alternância de Tabelas (Ativas x Histórico)
                  if (_activeTab == EmergencyTab.ativas) ...[
                    if (viewModel.isLoading)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(40),
                          child: CircularProgressIndicator(),
                        ),
                      )
                    else if (viewModel.emergencias.isEmpty)
                      _buildEmptyState('Sem emergências ativas')
                    else
                      MedicoReguladorTableWidget(
                        emergencias: viewModel.emergencias,
                        onActionTap: (item) {
                          _handleAction(context, item);
                        },
                      ),
                  ] else ...[
                    if (_historicoViewModel.isLoading)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(40),
                          child: CircularProgressIndicator(),
                        ),
                      )
                    else if (_historicoViewModel.historico.isEmpty)
                      _buildEmptyState('Sem emergências no histórico')
                    else
                      HistoricoTableWidget(
                        historico: _historicoViewModel.historico,
                      ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Componente para o Estado Vazio (Idêntico ao TARM)
  Widget _buildEmptyState(String mensagem) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 80.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(
              Icons.assignment_outlined,
              size: 64,
              color: Color(0xFF4B5563),
            ),
            const SizedBox(height: 12),
            Text(
              mensagem,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleAction(
    BuildContext context,
    MedicoReguladorEmergenciaModel item,
  ) async {
    switch (item.acaoTipo) {
      case TipoAcaoMR.regular:
        final resultado = await Navigator.pushNamed(
          context,
          '/regular_emergencia_mr',
          arguments: item.id,
        );

        if (!context.mounted) return;

        if (resultado == true) {
          await context
              .read<MedicoReguladorEmergencieViewModel>()
              .loadEmergencias();
        }
        break;

      case TipoAcaoMR.riscoRelatado:
        if (item.id == null || item.id!.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Ocorrência sem identificador válido.'),
              backgroundColor: Colors.red,
            ),
          );
          break;
        }

        final viewModel = context.read<MedicoReguladorEmergencieViewModel>();

        final resultado = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => RiscoRelatadoModal(
            numeroChamado: item.numero,
            relatoEquipe: item.relatoRisco ?? '',
            onConfirmar: (orgao, retorno) async {
              await viewModel.finalizarRiscoRelatado(
                occurrenceId: item.id!,
                orgaoAcionado: orgao,
                retornoOrgao: retorno,
              );
            },
          ),
        );

        if (!context.mounted) return;

        if (resultado == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Ocorrência ${item.numero} encerrada como Atendido por outro órgão.',
              ),
              backgroundColor: const Color(0xFF16A34A),
            ),
          );
        }
        break;

      case TipoAcaoMR.definirConduta:
        final resultado = await Navigator.pushNamed(
          context,
          '/definir_conduta_mr',
          arguments: item.id,
        );

        if (!context.mounted) return;

        if (resultado == true) {
          await context
              .read<MedicoReguladorEmergencieViewModel>()
              .loadEmergencias(silencioso: true);
        }
        break;

      case TipoAcaoMR.finalizar:
        if (item.id == null || item.id!.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Ocorrência sem identificador válido.'),
              backgroundColor: Colors.red,
            ),
          );
          break;
        }

        final viewModel = context.read<MedicoReguladorEmergencieViewModel>();
        final messenger = ScaffoldMessenger.of(context);

        try {
          await viewModel.finalizarAtendimento(item.id!);

          if (!context.mounted) break;

          messenger.showSnackBar(
            SnackBar(
              content: Text(
                'Emergência ${item.numero} finalizada com sucesso.',
              ),
              backgroundColor: const Color(0xFF16A34A),
            ),
          );
        } catch (e) {
          if (!context.mounted) break;

          messenger.showSnackBar(
            SnackBar(
              content: Text('Erro ao finalizar atendimento: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
        break;
      case TipoAcaoMR.nenhuma:
        break;
    }
  }

  void _desconectar(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }
}