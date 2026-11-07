import 'package:flutter/material.dart';

import '../../DesingSystem/Components/Buttons/PrimaryButton.dart';
import '../../DesingSystem/Components/Color/AppColors.dart';
import '../../DesingSystem/Components/EmptyState/EmptyEmergenciasWidget.dart';
import '../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../DesingSystem/Components/Inputs/SearchInputField.dart';
import '../../DesingSystem/Components/Table/EmergenciasTableWidget.dart';
import '../../DesingSystem/Components/Table/HistoricoTableWidget.dart';
import '../../DesingSystem/Components/Tabs/EmergencyTabsWidget.dart';
import '../HistoricoEmergencias/HistoricoEmergencieService.dart';
import '../HistoricoEmergencias/HistoricoEmergencieViewModel.dart';
import 'ActiveEmergencieViewModel.dart';
import 'package:provider/provider.dart';

class EmergenciasMainView extends StatefulWidget {
  const EmergenciasMainView({Key? key}) : super(key: key);

  @override
  State<EmergenciasMainView> createState() => _EmergenciasMainViewState();
}

class _EmergenciasMainViewState extends State<EmergenciasMainView> {
  EmergencyTab _currentTab = EmergencyTab.ativas;

  late final ActiveEmergencieViewModel _activeViewModel;
  late final HistoricoEmergencieViewModel _historicoViewModel;
  bool _inicializado = false;

  @override
  void initState() {
    super.initState();

    _historicoViewModel = HistoricoEmergencieViewModel(
      HistoricoEmergencieService(),
    );

    _historicoViewModel.addListener(_onStateChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_inicializado) {
      _inicializado = true;

      _activeViewModel = context.read<ActiveEmergencieViewModel>();

      _activeViewModel.addListener(_onStateChanged);
      _activeViewModel.loadEmergencias();
    }
  }

  void _onStateChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _activeViewModel.removeListener(_onStateChanged);
    _historicoViewModel.removeListener(_onStateChanged);
    _historicoViewModel.dispose();

    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_currentTab == EmergencyTab.ativas) {
      _activeViewModel.filterSearch(query);
    } else {
      _historicoViewModel.filterSearch(query);
    }
  }

  void _onTabChanged(EmergencyTab newTab) {
    if (_currentTab == newTab) return;

    setState(() {
      _currentTab = newTab;
    });

    if (newTab == EmergencyTab.historico) {
      _historicoViewModel.loadHistorico();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isAtivas = _currentTab == EmergencyTab.ativas;
    final bool isLoading = isAtivas ? _activeViewModel.isLoading : _historicoViewModel.isLoading;
    final bool isEmpty = isAtivas ? _activeViewModel.isEmpty : _historicoViewModel.isEmpty;

    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: Column(
        children: [
          // 1. Cabeçalho Superior SIGRU (Estático, sem recarregar)
          SigruHeader(),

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
                      EmergencyTabsWidget(
                        activeTab: _currentTab,
                        onTabChanged: _onTabChanged,
                      ),
                      const Spacer(),
                      Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        clipBehavior: Clip.antiAlias,
                        child: SearchInputField(
                          onChanged: _onSearchChanged,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  PrimaryButton(
                    label: 'Nova emergência',
                    icon: Icons.add,
                    onPressed: () {
                      Navigator.pushNamed(context, '/nova_emergencia');
                    },
                  ),
                  const SizedBox(height: 24),

                  // 3. Alternância suave: Apenas a tabela/estado vazio é substituído!
                  if (isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(40.0),
                        child: CircularProgressIndicator(color: AppColors.primaryBlack),
                      ),
                    )
                  else if (isEmpty)
                    const EmptyEmergenciasWidget()
                  else if (isAtivas)
                    EmergenciasTableWidget(emergencias: _activeViewModel.emergencias)
                  else
                    HistoricoTableWidget(historico: _historicoViewModel.historico),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}