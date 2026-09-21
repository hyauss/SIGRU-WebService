import 'package:flutter/material.dart';
import '../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../DesingSystem/Components/EmptyState/EmptyEmergenciasWidget.dart';
import '../../DesingSystem/Components/Table/EmergenciasTableWidget.dart';
import '../../DesingSystem/Components/Color/AppColors.dart';
import 'ActiveEmergencieService.dart';
import 'ActiveEmergencieViewModel.dart';

class ActiveEmergencieView extends StatefulWidget {
  const ActiveEmergencieView({Key? key}) : super(key: key);

  @override
  State<ActiveEmergencieView> createState() => _ActiveEmergencieViewState();
}

class _ActiveEmergencieViewState extends State<ActiveEmergencieView> {
  late final ActiveEmergencieViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = ActiveEmergencieViewModel(ActiveEmergencieService());
    _viewModel.addListener(() {
      if (mounted) setState(() {});
    });
    _viewModel.loadEmergencias();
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
                      // Aba Ativa: "Emergências ativas" com destaque em pílula azul igual ao Figma
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.activeTabBackground,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'Emergências ativas',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBlack,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Aba Inativa: "Histórico de emergências"
                      const Text(
                        'Histórico de emergências',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const Spacer(),

                      // Campo de Busca
                      SizedBox(
                        width: 220,
                        height: 36,
                        child: TextField(
                          onChanged: _viewModel.filterSearch,
                          decoration: InputDecoration(
                            hintText: 'Buscar...',
                            hintStyle: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                            prefixIcon: const Icon(Icons.search, size: 16, color: AppColors.textSecondary),
                            contentPadding: const EdgeInsets.symmetric(vertical: 0),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6),
                              borderSide: const BorderSide(color: AppColors.borderGrey),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6),
                              borderSide: const BorderSide(color: AppColors.borderGrey),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Botão Nova Emergência
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add, size: 16),
                    label: const Text('Nova emergência', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlack,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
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
                    EmergenciasTableWidget(emergencias: _viewModel.emergencias),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}