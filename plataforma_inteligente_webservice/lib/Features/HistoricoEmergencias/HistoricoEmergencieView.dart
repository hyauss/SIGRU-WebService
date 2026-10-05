import 'package:flutter/material.dart';

import '../../DesingSystem/Components/Buttons/PrimaryButton.dart';
import '../../DesingSystem/Components/Color/AppColors.dart';
import '../../DesingSystem/Components/EmptyState/EmptyEmergenciasWidget.dart';
import '../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../DesingSystem/Components/Inputs/SearchInputField.dart';
import '../../DesingSystem/Components/Table/HistoricoTableWidget.dart';
import '../../DesingSystem/Components/Tabs/EmergencyTabsWidget.dart';
import 'HistoricoEmergencieService.dart';
import 'HistoricoEmergencieViewModel.dart';

class HistoricoEmergencieView extends StatefulWidget {
  const HistoricoEmergencieView({Key? key}) : super(key: key);

  @override
  State<HistoricoEmergencieView> createState() => _HistoricoEmergencieViewState();
}

class _HistoricoEmergencieViewState extends State<HistoricoEmergencieView> {
  late final HistoricoEmergencieViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = HistoricoEmergencieViewModel(HistoricoEmergencieService());
    _viewModel.addListener(() {
      if (mounted) setState(() {});
    });
    _viewModel.loadHistorico();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: Column(
        children: [
          // 1. Cabeçalho Superior SIGRU
          SigruHeader(
            onLogout: () => Navigator.pushReplacementNamed(context, '/'),
          ),

          // 2. Conteúdo Principal
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Abas e Campo de Busca
                  Row(
                    children: [
                      const EmergencyTabsWidget(activeTab: EmergencyTab.historico),
                      const Spacer(),
                      SearchInputField(
                        onChanged: _viewModel.filterSearch,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Botão Nova Emergência
                  PrimaryButton(
                    label: 'Nova emergência',
                    icon: Icons.add,
                    onPressed: () {
                      Navigator.pushNamed(context, '/nova_emergencia');
                    },
                  ),
                  const SizedBox(height: 24),

                  // 3. Renderização Condicional
                  if (_viewModel.isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(40.0),
                        child: CircularProgressIndicator(color: AppColors.primaryBlack),
                      ),
                    )
                  else if (_viewModel.isEmpty)
                    const EmptyEmergenciasWidget()
                  else
                    HistoricoTableWidget(historico: _viewModel.historico),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}