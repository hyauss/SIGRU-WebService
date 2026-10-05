import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Componentes do Design System
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Header/SigruHeader.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Tabs/EmergencyTabsWidget.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Inputs/SearchInputField.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Table/MedicoReguladorTableWidget.dart';

// Import do Modal de Desistência
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Modal/DesistenciaSolicitacao.dart';

// Camadas da Feature
import 'MedicoReguladorEmergenciaModel.dart';
import 'MedicoReguladorEmergencieService.dart';
import 'MedicoReguladorEmergencieViewModel.dart';

class MedicoReguladorMainView extends StatelessWidget {
  const MedicoReguladorMainView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MedicoReguladorEmergencieViewModel(
        MedicoReguladorEmergencieService(),
      )..loadEmergencias(),
      child: const _MedicoReguladorMainContent(),
    );
  }
}

class _MedicoReguladorMainContent extends StatefulWidget {
  const _MedicoReguladorMainContent({Key? key}) : super(key: key);

  @override
  State<_MedicoReguladorMainContent> createState() =>
      __MedicoReguladorMainContentState();
}

class __MedicoReguladorMainContentState
    extends State<_MedicoReguladorMainContent> {
  EmergencyTab _activeTab = EmergencyTab.ativas;

  @override
  void initState() {
    super.initState();
    // Dispara o modal automaticamente logo após a renderização da tela
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _exibirModalDesistencia(context);
    });
  }

  void _exibirModalDesistencia(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => DesistenciaSolicitacaoModal(
        solicitacaoCancelada: '(RT1) Afogamento',
        dataHora: '24/06/2026 às 08:58',
        motivoCancelamento:
            'O solicitante informou que a vítima foi retirada da água por populares e não necessita mais de atendimento de urgência.',
        onConfirmar: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Desistência registrada com sucesso!'),
              backgroundColor: Color(0xFF16A34A),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<MedicoReguladorEmergencieViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // 1. Cabeçalho Principal
          const SigruHeader(),

          // 2. Conteúdo Principal
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      EmergencyTabsWidget(
                        activeTab: _activeTab,
                        onTabChanged: (tab) {
                          setState(() {
                            _activeTab = tab;
                          });
                        },
                      ),
                      SizedBox(
                        width: 320,
                        child: SearchInputField(
                          hintText: 'Buscar por número, apelido ou status...',
                          onChanged: (value) {
                            viewModel.filterSearch(value);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Tabela
                  if (viewModel.isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(40.0),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else if (viewModel.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(40.0),
                        child: Text(
                          'Nenhuma emergência encontrada.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    )
                  else
                    MedicoReguladorTableWidget(
                      emergencias: viewModel.emergencias,
                      onActionTap: (item) {
                        _handleAction(context, item);
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      // Botão Flutuante para testar o modal a qualquer momento
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _exibirModalDesistencia(context),
        backgroundColor: const Color(0xFFF97316),
        icon: const Icon(Icons.notifications_active, color: Colors.white),
        label: const Text(
          'Testar Modal Desistência',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  void _handleAction(BuildContext context, MedicoReguladorEmergenciaModel item) {
    switch (item.acaoTipo) {
      case TipoAcaoMR.regular:
        _exibirModalDesistencia(context);
        break;

      case TipoAcaoMR.riscoRelatado:
        // Modal de Risco
        break;

      case TipoAcaoMR.definirConduta:
        Navigator.pushNamed(context, '/selected_emergency');
        break;

      case TipoAcaoMR.finalizar:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Emergência ${item.numero} finalizada.'),
            backgroundColor: const Color(0xFF16A34A),
          ),
        );
        break;
    }
  }
}