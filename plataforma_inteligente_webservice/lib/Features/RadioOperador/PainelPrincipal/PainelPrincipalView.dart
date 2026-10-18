import 'package:flutter/material.dart';
import '../../../DesingSystem/Components/Badges/StatusBadge.dart';
import '../../../DesingSystem/Components/Color/AppColors.dart';
import '../../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../../DesingSystem/Components/Map/MapPlaceholder.dart';
import 'Models/PainelEmergencyModel.dart';
import 'Models/PainelResourceModel.dart';
import '../Empenhar/EmpenharView.dart';
import '../Empenhar/EmergenciaEmpenhadaView.dart';
import 'PainelPrincipalService.dart';
import 'PainelPrincipalViewModel.dart';
import 'package:provider/provider.dart';

class PainelPrincipalView extends StatefulWidget {
  const PainelPrincipalView({super.key});

  @override
  State<PainelPrincipalView> createState() => _PainelPrincipalViewState();
}

class _PainelPrincipalViewState extends State<PainelPrincipalView> {
  late final PainelPrincipalViewModel _viewModel;
  final Set<String> _releasingEmergencies = {};

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<PainelPrincipalViewModel>();
    _viewModel.addListener(_onViewModelChanged);
    _viewModel.loadPanel();
  }

  void _onViewModelChanged() {
    if (mounted) setState(() {});
  }

  PainelResourceModel? _resourceForEmergency(
    PainelEmergencyModel emergency,
  ) {
    String normalize(String value) {
      return value
          .trim()
          .toUpperCase()
          .replaceFirst(RegExp(r'^AMB-'), '');
    }

    for (final resource in _viewModel.resources) {
      if (normalize(resource.placa) == normalize(emergency.recurso) ||
          normalize(resource.nome) == normalize(emergency.recurso)) {
        return resource;
      }
    }

    return null;
  }

  bool _canReleaseAmbulance(PainelEmergencyModel emergency) {
    final resource = _resourceForEmergency(emergency);

    return resource?.status == 'Aguardando liberação do RO';
  }

  @override
  void dispose() {
    _viewModel.removeListener(_onViewModelChanged);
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
          'Emergência ${emergency.numero} empenhada para $resourceName',
        ),
      ),
    );
  }

  Future<void> _openAssignedEmergency(PainelEmergencyModel emergency) async {
    final resource = _viewModel.resources.firstWhere(
      (item) => item.nome == emergency.recurso,
      orElse:
          () => PainelResourceModel(
            nome: emergency.recurso,
            status: emergency.status,
            localizacao: emergency.municipio,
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
      arguments: emergency.idParaDetalhes,
    );
  }

  Future<void> _openResourceDetails(PainelResourceModel resource) {
    return showDialog<void>(
      context: context,
      builder:
          (_) => Align(
            alignment: const Alignment(0, 0.65),
            child: _AmbulanceDetailsDialog(resource: resource),
          ),
    );
  }

  Future<void> _releaseAmbulance(PainelEmergencyModel emergency) async {
    final id = emergency.idParaDetalhes;

    if (_releasingEmergencies.contains(id)) return;

    setState(() {
      _releasingEmergencies.add(id);
    });

    try {
      final success = await _viewModel.releaseAmbulance(emergency);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? 'Ambulância ${emergency.recurso} liberada com sucesso.'
                : (_viewModel.error ?? 'Não foi possível liberar a ambulância.'),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _releasingEmergencies.remove(id);
        });
      }
    }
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
                      _SmallText(emergency.numero),
                      onTap: onTap == null ? null : () => onTap(emergency),
                    ),
                    if (showSeverity)
                      DataCell(_SeverityDot(color: emergency.corGravidade)),
                    DataCell(
                      _EmergencyNickname(
                        apelido: emergency.apelido,
                        hasCobrancaAlerta:
                            emergency.hasCobrancaAlerta,
                      ),
                    ),
                    DataCell(_SmallText(emergency.municipio)),
                    DataCell(_SmallText(emergency.bairro)),
                    DataCell(_SmallText(emergency.recurso, maxWidth: 170)),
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
                      DataCell(
                        StatusBadge(
                          status: _resourceForEmergency(emergency)?.status ?? 'Status indisponível',
                        ),
                      ),
                      DataCell(
                        onOpenAssigned != null && _canReleaseAmbulance(emergency)
                            ? IconButton(
                                tooltip: 'Liberar ambulância',
                                onPressed: _releasingEmergencies.contains(
                                  emergency.idParaDetalhes,
                                )
                                    ? null
                                    : () => _releaseAmbulance(emergency),
                                icon: _releasingEmergencies.contains(
                                  emergency.idParaDetalhes,
                                )
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                style: IconButton.styleFrom(
                                  backgroundColor: const Color(0xFF255F58),
                                  disabledBackgroundColor: const Color(0xFF255F58),
                                  minimumSize: const Size(30, 30),
                                  padding: const EdgeInsets.all(4),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              )
                            : const Icon(
                                Icons.chevron_right,
                                size: 18,
                                color: Colors.black87,
                              ),
                        onTap: onOpenAssigned == null ||
                                _canReleaseAmbulance(emergency)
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
                    DataCell(
                      _SmallText(resource.nome),
                      onTap: () => _openResourceDetails(resource),
                    ),
                    DataCell(
                      _ResourceBadge(resource.status),
                      onTap: () => _openResourceDetails(resource),
                    ),
                    DataCell(
                      _LocateOnMapButton(
                        onPressed: () => _openResourceDetails(resource),
                      ),
                    ),
                    DataCell(
                      Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: Colors.black87,
                      ),
                      onTap: () => _openResourceDetails(resource),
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
  final String apelido;
  final bool hasCobrancaAlerta;

  const _EmergencyNickname({
    required this.apelido,
    required this.hasCobrancaAlerta,
  });

  @override
  Widget build(BuildContext context) {
    const Color cobrancaMaroon = Color(0xFF611C28);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SmallText(apelido, maxWidth: 230),

        if (hasCobrancaAlerta) ...[
          const SizedBox(width: 10),
          Container(
            width: 22,
            height: 22,
            decoration: const BoxDecoration(
              color: cobrancaMaroon,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                '!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  height: 1.0,
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            'Cobrança\nfeita',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: cobrancaMaroon,
              height: 1.1,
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

class _AmbulanceDetailsDialog extends StatelessWidget {
  final PainelResourceModel resource;

  const _AmbulanceDetailsDialog({required this.resource});

  @override
  Widget build(BuildContext context) {
    final groups = <String, Map<String, String>>{
      'Diagnóstico e Monitoramento': {
        'Falhas': resource.falhas,
        'Testes': resource.testes,
        'Emissão': resource.emissao,
      },
      'Segurança do Veículo': {
        'Airbag': resource.airbag,
        'Estabilidade': resource.estabilidade,
      },
      'Sistema Elétrico': {'Bateria': resource.bateria},
      'Condições e Temperaturas': {
        'Temp. Arref.': resource.temperaturaArrefecimento,
        'Temp. Óleo': resource.temperaturaOleo,
      },
      'Combustível e Alimentação': {
        'Combustível': resource.combustivel,
        'Pressão Comb.': resource.pressaoCombustivel,
      },
      'Desempenho do Motor': {
        'RPM': resource.rpm,
        'Velocidade': resource.velocidade,
        'Fluxo de ar entrada': resource.fluxoArEntrada,
        'Acelerador': resource.acelerador,
        'Pressão coletor': resource.pressaoColetor,
      },
      'Identificação do Veículo': {
        'Recurso': resource.nome,
        'VIN': resource.vin,
        'Placa': resource.placa,
      },
      'Localização': {
        'Latitude': resource.latitude,
        'Longitude': resource.longitude,
        'Município': resource.localizacao,
      },
    };

    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: 1080,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.86,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                color: const Color(0xFFB8D0FF),
                child: Text(
                  'DETALHES DO RECURSO: ${resource.nome}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(12),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final columns =
                          constraints.maxWidth >= 900
                              ? 4
                              : constraints.maxWidth >= 560
                              ? 2
                              : 1;
                      const spacing = 10.0;
                      final cardWidth =
                          (constraints.maxWidth - spacing * (columns - 1)) /
                          columns;

                      return Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children:
                            groups.entries.map((group) {
                              return SizedBox(
                                width: cardWidth,
                                child: _AmbulanceDetailsGroup(
                                  title: group.key,
                                  fields: group.value,
                                ),
                              );
                            }).toList(),
                      );
                    },
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                color: const Color(0xFFB8D0FF),
                alignment: Alignment.centerRight,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF30479A),
                  ),
                  child: const Text('Fechar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AmbulanceDetailsGroup extends StatelessWidget {
  final String title;
  final Map<String, String> fields;

  const _AmbulanceDetailsGroup({
    required this.title,
    required this.fields,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: const Color(0xFFEAEAEA),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              title,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
            ),
          ),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children:
                fields.entries.map((field) {
                  return Container(
                    constraints: const BoxConstraints(minWidth: 60),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          field.key,
                          style: const TextStyle(
                            fontSize: 8,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          field.value,
                          style: const TextStyle(fontSize: 9),
                        ),
                      ],
                    ),
                  );
                }).toList(),
          ),
        ],
      ),
    );
  }
}

class _LocateOnMapButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _LocateOnMapButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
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
  Color get corGravidade => switch (gravidade) {
    'R02' || 'R07' => const Color(0xFFE65B52),
    'R73' || 'R20' => const Color(0xFFF0BE37),
    _ => const Color(0xFF4D9E61),
  };
}
