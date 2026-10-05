import 'package:flutter/material.dart';
import '../../DesingSystem/Components/Badges/StatusBadge.dart';
import '../../DesingSystem/Components/Color/AppColors.dart';
import '../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../DesingSystem/Components/Map/MapPlaceholder.dart';
import 'Models/PainelEmergencyModel.dart';
import 'Models/PainelResourceModel.dart';
import '../Empenhar/EmpenharView.dart';
import '../Empenhar/EmergenciaEmpenhadaView.dart';
import 'PainelPrincipalService.dart';
import 'PainelPrincipalViewModel.dart';

class PainelPrincipalView extends StatefulWidget {
  const PainelPrincipalView({super.key});

  @override
  State<PainelPrincipalView> createState() => _PainelPrincipalViewState();
}

class _PainelPrincipalViewState extends State<PainelPrincipalView> {
  late final PainelPrincipalViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = PainelPrincipalViewModel(PainelPrincipalService());
    _viewModel.addListener(_onViewModelChanged);
    _viewModel.loadPanel();
  }

  void _onViewModelChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _viewModel.removeListener(_onViewModelChanged);
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _openAssignment(PainelEmergencyModel emergency) async {
    final selectedResource = await Navigator.push<PainelResourceModel>(
      context,
      MaterialPageRoute(
        builder:
            (_) => EmpenharView(
              emergency: emergency,
              resources: _viewModel.resources,
            ),
      ),
    );
    if (selectedResource == null || !mounted) return;

    final resourceName = await _viewModel.assignEmergency(
      emergency,
      selectedResource,
    );
    if (!mounted) return;
    if (resourceName == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _viewModel.error ?? 'Não foi possível empenhar a emergência.',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Emergência ${emergency.number} empenhada para $resourceName',
        ),
      ),
    );
  }

  Future<void> _openAssignedEmergency(PainelEmergencyModel emergency) async {
    final resource = _viewModel.resources.firstWhere(
      (item) => item.name == emergency.resource,
      orElse:
          () => PainelResourceModel(
            name: emergency.resource,
            status: emergency.status,
            location: emergency.city,
          ),
    );

    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder:
            (_) => EmergenciaEmpenhadaView(
              emergency: emergency,
              resource: resource,
            ),
      ),
    );
  }

  void _openEmergency(PainelEmergencyModel emergency) {
    Navigator.pushNamed(
      context,
      '/selected_emergency',
      arguments: emergency.number,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: Column(
        children: [
          // SigruHeader(
          //   onLogout: () => Navigator.pushReplacementNamed(context, '/'),
          // ),
          const SigruHeader(),
          Expanded(
            child:
                _viewModel.isLoading
                    ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryBlack,
                      ),
                    )
                    : _viewModel.error != null &&
                        _viewModel.unassignedEmergencies.isEmpty
                    ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(_viewModel.error!, textAlign: TextAlign.center),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: _viewModel.loadPanel,
                            child: const Text('Tentar novamente'),
                          ),
                        ],
                      ),
                    )
                    : LayoutBuilder(
                      builder: (context, constraints) {
                        final horizontalPadding =
                            constraints.maxWidth < 700 ? 12.0 : 36.0;
                        return SingleChildScrollView(
                          padding: EdgeInsets.symmetric(
                            horizontal: horizontalPadding,
                            vertical: 18,
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1500),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _buildTabs(),
                                  const SizedBox(height: 14),
                                  _buildEmergencyPanel(
                                    title: 'Emergências sem empenho',
                                    emergencies:
                                        _viewModel.unassignedEmergencies,
                                    showSeverity: true,
                                    onAssign: _openAssignment,
                                  ),
                                  const SizedBox(height: 16),
                                  _buildEmergencyPanel(
                                    title: 'Emergências empenhadas',
                                    emergencies: _viewModel.assignedEmergencies,
                                    showSeverity: true,
                                    onTap: _openEmergency,
                                    onOpenAssigned: _openAssignedEmergency,
                                  ),
                                  const SizedBox(height: 16),
                                  _buildResourcesSection(_viewModel.resources),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.activeTabBackground,
            borderRadius: BorderRadius.circular(5),
          ),
          child: const Text(
            'Painel principal',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(width: 10),
        InkWell(
          onTap:
              () => Navigator.pushReplacementNamed(
                context,
                '/historico_emergencias',
              ),
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 7),
            child: Text(
              'Histórico de emergências',
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmergencyPanel({
    required String title,
    required List<PainelEmergencyModel> emergencies,
    required bool showSeverity,
    ValueChanged<PainelEmergencyModel>? onAssign,
    ValueChanged<PainelEmergencyModel>? onTap,
    ValueChanged<PainelEmergencyModel>? onOpenAssigned,
  }) {
    final hasAssignmentAction = onAssign != null;
    final columns = <DataColumn>[
      const DataColumn(label: _TableHeading('Número')),
      if (showSeverity) const DataColumn(label: _TableHeading('Grav.')),
      const DataColumn(label: _TableHeading('Apelido')),
      const DataColumn(label: _TableHeading('Município')),
      const DataColumn(label: _TableHeading('Bairro')),
      const DataColumn(label: _TableHeading('Recurso')),
      if (hasAssignmentAction)
        const DataColumn(label: SizedBox.shrink())
      else ...[
        const DataColumn(label: _TableHeading('Status')),
        const DataColumn(label: SizedBox.shrink()),
      ],
    ];

    return _Panel(
      title: title,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowHeight: 32,
          dataRowMinHeight: 32,
          dataRowMaxHeight: 38,
          horizontalMargin: 8,
          columnSpacing: 16,
          columns: columns,
          rows:
              emergencies.map((emergency) {
                return DataRow(
                  cells: [
                    DataCell(
                      _SmallText(emergency.number),
                      onTap: onTap == null ? null : () => onTap(emergency),
                    ),
                    if (showSeverity)
                      DataCell(_SeverityDot(color: emergency.severityColor)),
                    DataCell(
                      _EmergencyNickname(
                        nickname: emergency.nickname,
                        hasBrevityRequest: emergency.hasBrevityRequest,
                      ),
                    ),
                    DataCell(_SmallText(emergency.city)),
                    DataCell(_SmallText(emergency.neighborhood)),
                    DataCell(_SmallText(emergency.resource, maxWidth: 170)),
                    if (hasAssignmentAction)
                      DataCell(
                        TextButton(
                          onPressed: () => onAssign(emergency),
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            minimumSize: const Size(0, 26),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Empenhar',
                            style: TextStyle(fontSize: 10),
                          ),
                        ),
                      )
                    else ...[
                      DataCell(StatusBadge(status: emergency.status)),
                      DataCell(
                        Icon(
                          Icons.chevron_right,
                          size: 18,
                          color: Colors.black87,
                        ),
                        onTap:
                            onOpenAssigned == null
                                ? null
                                : () => onOpenAssigned(emergency),
                      ),
                    ],
                  ],
                );
              }).toList(),
        ),
      ),
    );
  }

  Widget _buildResourcesPanel(List<PainelResourceModel> resources) {
    return _Panel(
      title: 'Recursos',
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowHeight: 32,
          dataRowMinHeight: 32,
          dataRowMaxHeight: 38,
          horizontalMargin: 8,
          columnSpacing: 16,
          columns: const [
            DataColumn(label: _TableHeading('Recurso')),
            DataColumn(label: _TableHeading('Status')),
            DataColumn(label: SizedBox.shrink()),
            DataColumn(label: SizedBox.shrink()),
          ],
          rows:
              resources.map((resource) {
                return DataRow(
                  cells: [
                    DataCell(_SmallText(resource.name)),
                    DataCell(_ResourceBadge(resource.status)),
                    const DataCell(_LocateOnMapButton()),
                    const DataCell(
                      Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                );
              }).toList(),
        ),
      ),
    );
  }

  Widget _buildResourcesSection(List<PainelResourceModel> resources) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 760) {
          return Column(
            children: [
              _buildResourcesPanel(resources),
              const SizedBox(height: 16),
              const _Panel(title: 'Mapa', child: MapPlaceholder(height: 240)),
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: _buildResourcesPanel(resources)),
            const SizedBox(width: 16),
            const Expanded(
              flex: 2,
              child: _Panel(title: 'Mapa', child: MapPlaceholder(height: 240)),
            ),
          ],
        );
      },
    );
  }
}

class _Panel extends StatelessWidget {
  final String title;
  final Widget child;

  const _Panel({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderGrey),
        borderRadius: BorderRadius.circular(5),
      ),
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 2),
            child: Text(
              title,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _TableHeading extends StatelessWidget {
  final String text;
  const _TableHeading(this.text);

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.w600,
      color: AppColors.textSecondary,
    ),
  );
}

class _SmallText extends StatelessWidget {
  final String text;
  final double? maxWidth;
  const _SmallText(this.text, {this.maxWidth});

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(maxWidth: maxWidth ?? 140),
    child: Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(fontSize: 10),
    ),
  );
}

class _SeverityDot extends StatelessWidget {
  final Color color;
  const _SeverityDot({required this.color});

  @override
  Widget build(BuildContext context) => Container(
    width: 9,
    height: 9,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

class _EmergencyNickname extends StatelessWidget {
  final String nickname;
  final bool hasBrevityRequest;

  const _EmergencyNickname({
    required this.nickname,
    required this.hasBrevityRequest,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SmallText(nickname, maxWidth: 230),
        if (hasBrevityRequest) ...[
          const SizedBox(width: 5),
          Tooltip(
            message: 'Solicitação de brevidade',
            child: Semantics(
              label: 'Solicitação de brevidade',
              child: const Icon(
                Icons.notification_important,
                size: 15,
                color: Color(0xFFC62828),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _ResourceBadge extends StatelessWidget {
  final String status;
  const _ResourceBadge(this.status);

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Disponível' => const Color(0xFFD2F8D2),
      'Em atendimento' => const Color(0xFFD0E8FF),
      _ => const Color(0xFFFFE1E1),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        status,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 9),
      ),
    );
  }
}

class _LocateOnMapButton extends StatelessWidget {
  const _LocateOnMapButton();

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: null,
      icon: const Icon(Icons.location_on_outlined, size: 11),
      label: const Text('Localizar no mapa'),
      style: TextButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        disabledBackgroundColor: Colors.black,
        disabledForegroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        minimumSize: const Size(0, 22),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        textStyle: const TextStyle(fontSize: 9, fontWeight: FontWeight.w400),
      ),
    );
  }
}

extension on PainelEmergencyModel {
  Color get severityColor => switch (severity) {
    'R02' || 'R07' => const Color(0xFFE65B52),
    'R73' || 'R20' => const Color(0xFFF0BE37),
    _ => const Color(0xFF4D9E61),
  };
}
