import 'package:flutter/material.dart';

import '../../DesingSystem/Components/Color/AppColors.dart';
import '../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../DesingSystem/Components/Inputs/SearchInputField.dart';
import '../../DesingSystem/Components/Table/HistoricoTableWidget.dart';

import 'HistoricoEmergencieService.dart';
import 'HistoricoEmergencieViewModel.dart';
import '../../DesingSystem/Components/Color/AppColors.dart';

class HistoricoEmergencieView extends StatefulWidget {
  const HistoricoEmergencieView({super.key});

  @override
  State<HistoricoEmergencieView> createState() =>
      _HistoricoEmergencieViewState();
}

class _HistoricoEmergencieViewState
    extends State<HistoricoEmergencieView> {

  late final HistoricoEmergencieViewModel _viewModel;

  @override
  void initState() {
    super.initState();

    _viewModel = HistoricoEmergencieViewModel(
      HistoricoEmergencieService(),
    );

    _viewModel.addListener(_onStateChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      _viewModel.loadHistorico();
    });
  }

  void _onStateChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _viewModel.removeListener(_onStateChanged);
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: Column(
        children: [
          const SigruHeader(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 36,
                vertical: 18,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.pushReplacementNamed(
                                context,
                                '/painel_principal',
                              );
                            },
                            child: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 7),
                              child: Text(
                                'Painel principal',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.activeTabBackground,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: const Text(
                              'Histórico de emergências',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(
                        width: 320,
                        child: SearchInputField(
                          hintText: 'Buscar...',
                          onChanged: _viewModel.filterSearch,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  if (_viewModel.isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(40),
                        child: CircularProgressIndicator(
                          color: AppColors.primaryBlack,
                        ),
                      ),
                    )
                  else if (_viewModel.historico.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(40),
                        child: Text(
                          'Nenhuma emergência encontrada no histórico.',
                        ),
                      ),
                    )
                  else
                    HistoricoTableWidget(
                      historico: _viewModel.historico,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}