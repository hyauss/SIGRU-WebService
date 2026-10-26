import 'dart:async';
import 'package:flutter/material.dart';
import '../../../DesingSystem/Components/Badges/StatusBadge.dart';
import '../../../DesingSystem/Components/Color/AppColors.dart';
import '../../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../../DesingSystem/Components/Map/MapPlaceholder.dart';
import 'Models/PainelEmergencyModel.dart';
import 'Models/PainelResourceModel.dart';
import '../Empenhar/EmpenharView.dart';
import '../Empenhar/EmergenciaEmpenhadaView.dart';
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
  final GlobalKey _mapKey = GlobalKey();
  PainelResourceModel? _focusedResource;
  int _mapFocusTrigger = 0;
  Timer? _positionUpdateTimer;

  @override
  void initState() {
    super.initState();

    _viewModel = context.read<PainelPrincipalViewModel>();
    _viewModel.addListener(_onViewModelChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _viewModel.loadPanel();
    });

    _positionUpdateTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      if (mounted) {
        _viewModel.loadPanel(silencioso: true);
      }
    });
  }

  void _onViewModelChanged() {
    if (!mounted) return;
    if (_focusedResource != null) {
      final updated = _viewModel.resources.where(
        (r) => r.nome == _focusedResource!.nome,
      );
      if (updated.isNotEmpty) {
        _focusedResource = updated.first;
      }
    }
    setState(() {});
  }

  void _locateResourceOnMap(PainelResourceModel resource) {
    final coordinates = MapPlaceholder.parseCoordinates(resource);
    if (coordinates == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'A ambulância ${resource.nome} não possui coordenadas de GPS válidas no momento.',
          ),
        ),
      );
      return;
    }

    setState(() {
      _focusedResource = resource;
      _mapFocusTrigger++;
    });

    final mapContext = _mapKey.currentContext;
    if (mapContext != null) {
      Scrollable.ensureVisible(
        mapContext,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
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
    _positionUpdateTimer?.cancel();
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
    final resource = _resourceForEmergency(emergency);

    if (resource == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Não foi possível localizar os dados da ambulância empenhada.',
          ),
        ),
      );
      return;
    }

    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => EmergenciaEmpenhadaView(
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
    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Fechar detalhes do recurso',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 350),

      pageBuilder: (context, animation, secondaryAnimation) {
        return _AmbulanceDetailsDialog(resource: resource);
      },

      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );

        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(curvedAnimation),
          child: child,
        );
      },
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
    return Theme(
    data: Theme.of(context).copyWith(
      textTheme: Theme.of(context).textTheme.apply(
        fontFamily: 'Inter',
      ),
      primaryTextTheme: Theme.of(context).primaryTextTheme.apply(
        fontFamily: 'Inter',
      ),
    ),
    child: Scaffold(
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
        )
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
      if (showSeverity)
        const DataColumn(
          label: SizedBox(
            width: 32,
            child: Center(
              child: _TableHeading('Grav.'),
            ),
          ),
        ),
      const DataColumn(label: _TableHeading('Apelido')),
      const DataColumn(label: _TableHeading('Município')),
      const DataColumn(label: _TableHeading('Bairro')),
      DataColumn(
        label: _TableHeading(
          hasAssignmentAction ? 'Recurso solicitado' : 'Recurso empenhado',
        ),
      ),
      if (hasAssignmentAction)
        const DataColumn(
          label: SizedBox(width: 85),
          numeric: true,
        )
      else ...[
        const DataColumn(label: _TableHeading('Status')),
        const DataColumn(
          label: SizedBox(width: 110),
          numeric: true,
        ),
      ],
    ];

    return _Panel(
      title: title,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: constraints.maxWidth,
              ),
              child: DataTable(
                border: const TableBorder(
                  horizontalInside: BorderSide(
                    color: Color(0xFFE0E0E0),
                    width: 1,
                  ),
                ),
                dividerThickness: 0,
                headingRowHeight: 32,
                dataRowMinHeight: 40,
                dataRowMaxHeight: 48,
                horizontalMargin: 8,
                columnSpacing: 8,
                columns: columns,
                rows: emergencies.map((emergency) {
                  return DataRow(
                    cells: [
                      DataCell(
                        _SmallText(
                          emergency.numero,
                          color: const Color(0xFF828282),
                        ),
                        onTap: () => _openEmergency(emergency),
                      ),
                      if (showSeverity)
                        DataCell(
                          SizedBox(
                            width: 32,
                            child: Center(
                              child: _SeverityDot(
                                color: emergency.corGravidade,
                              ),
                            ),
                          ),
                        ),
                      DataCell(
                        _EmergencyNickname(
                          apelido: emergency.apelido,
                          hasCobrancaAlerta:
                              emergency.hasCobrancaAlerta,
                        ),
                      ),
                      DataCell(
                        _SmallText(emergency.municipio),
                      ),
                      DataCell(
                        _SmallText(
                          emergency.bairro.trim().isEmpty || emergency.bairro == 'null'
                              ? '--'
                              : emergency.bairro,
                        ),
                      ),
                      DataCell(
                        SizedBox(
                          width: hasAssignmentAction ? 260 : 170,
                          child: _SmallText(
                            hasAssignmentAction
                                ? emergency.recursoSolicitado
                                : emergency.recurso,
                            maxWidth: hasAssignmentAction ? 260 : 170,
                          ),
                        ),
                      ),
                      if (hasAssignmentAction)
                        DataCell(
                          TextButton(
                            onPressed: () => onAssign(emergency),
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              minimumSize: const Size(0, 30),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Empenhar',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(
                                  Icons.chevron_right,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          )
                        )
                      else ...[
                        DataCell(
                          StatusBadge(
                            status:
                                _resourceForEmergency(emergency)
                                    ?.status ??
                                'Status indisponível',
                          ),
                        ),
                        DataCell(
                          onOpenAssigned != null &&
                                  _canReleaseAmbulance(emergency)
                              ? IconButton(
                                  tooltip: 'Liberar ambulância',
                                  onPressed:
                                      _releasingEmergencies.contains(
                                        emergency.idParaDetalhes,
                                      )
                                      ? null
                                      : () => _releaseAmbulance(
                                          emergency,
                                        ),
                                  icon:
                                      _releasingEmergencies.contains(
                                        emergency.idParaDetalhes,
                                      )
                                      ? const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child:
                                              CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 18,
                                        ),
                                  style: IconButton.styleFrom(
                                    backgroundColor:
                                        const Color(0xFF255F58),
                                    disabledBackgroundColor:
                                        const Color(0xFF255F58),
                                    minimumSize:
                                        const Size(30, 30),
                                    padding:
                                        const EdgeInsets.all(4),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(6),
                                    ),
                                  ),
                                )
                              : const SizedBox(
                                  width: 110,
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: _TableArrow(),
                                  ),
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
        },
      ),
    );
  }

  
  Widget _buildResourcesPanel(
    List<PainelResourceModel> resources,
  ) {
    return _Panel(
      title: 'Recursos',
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: constraints.maxWidth,
              ),
              child: DataTable(
                border: const TableBorder(
                  horizontalInside: BorderSide(
                    color: Color(0xFFE0E0E0),
                    width: 1,
                  ),
                ),
                dividerThickness: 0,
                headingRowHeight: 32,
                dataRowMinHeight: 40,
                dataRowMaxHeight: 48,
                horizontalMargin: 8,
                columnSpacing: 8,
                columns: const [
                  DataColumn(
                    label: _TableHeading('Recurso'),
                  ),
                  DataColumn(
                    label: _TableHeading('Status'),
                  ),
                  DataColumn(
                    label: SizedBox.shrink(),
                  ),
                  DataColumn(
                    label: SizedBox(width: 13),
                    numeric: true,
                  ),
                ],
                rows: resources.map((resource) {
                  final isFocused = _focusedResource?.nome == resource.nome;
                  return DataRow(
                    color: WidgetStateProperty.resolveWith<Color?>(
                      (states) => isFocused ? const Color(0xFFF0F3FF) : null,
                    ),
                    cells: [
                      DataCell(
                        _SmallText(resource.nome),
                        onTap: () =>
                            _openResourceDetails(resource),
                      ),
                      DataCell(
                        StatusBadge(status: resource.status),
                        onTap: () =>
                            _openResourceDetails(resource),
                      ),
                      DataCell(
                        _LocateOnMapButton(
                          onPressed: () =>
                              _locateResourceOnMap(resource),
                        ),
                      ),
                      DataCell(
                        const Align(
                          alignment: Alignment.centerRight,
                          child: _TableArrow(),
                        ),
                        onTap: () => _openResourceDetails(resource),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildResourcesSection(List<PainelResourceModel> resources) {
    final mapPanel = _Panel(
      key: _mapKey,
      title: 'Mapa',
      child: MapPlaceholder(
        height: 240,
        resources: resources,
        emergencies: [
          ..._viewModel.unassignedEmergencies,
          ..._viewModel.assignedEmergencies,
        ],
        focusedResource: _focusedResource,
        focusTrigger: _mapFocusTrigger,
        onResourceTap: (resource) {
          setState(() {
            _focusedResource = resource;
          });
        },
        onRefresh: () => _viewModel.loadPanel(silencioso: true),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 760) {
          return Column(
            children: [
              _buildResourcesPanel(resources),
              const SizedBox(height: 16),
              mapPanel,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 1, child: _buildResourcesPanel(resources)),
            const SizedBox(width: 16),
            Expanded(
              flex: 1,
              child: mapPanel,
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

  const _Panel({super.key, required this.title, required this.child});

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
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 0),
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 16),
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
      fontFamily: 'Inter',
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: Color(0xFF828282),
    ),
  );
}

class _SmallText extends StatelessWidget {
  final String text;
  final double? maxWidth;
  final Color color;

  const _SmallText(
    this.text, {
    this.maxWidth,
    this.color = Colors.black,
  });

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(maxWidth: maxWidth ?? 140),
    child: Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: color,
      ),
    ),
  );
}

class _SeverityDot extends StatelessWidget {
  final Color color;
  const _SeverityDot({required this.color});

  @override
  Widget build(BuildContext context) => Container(
    width: 16,
    height: 16,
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
        _SmallText(apelido, maxWidth: 350),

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

Future<void> abrirDetalhesAmbulancia(
  BuildContext context,
  PainelResourceModel resource,
) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Fechar detalhes do recurso',
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 350),
    pageBuilder: (context, animation, secondaryAnimation) {
      return _AmbulanceDetailsDialog(resource: resource);
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curvedAnimation = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );

      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(curvedAnimation),
        child: child,
      );
    },
  );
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
      alignment: Alignment.bottomCenter,
      insetPadding: const EdgeInsets.only(
        bottom: 0,
        left: 20,
        right: 20,
        top: 24,
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(
          maxWidth: 1500,
          maxHeight: MediaQuery.sizeOf(context).height * 0.90,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // CABEÇALHO
            Container(
              width: double.infinity,
              color: const Color(0xFFB8D0FF),
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 26,
              ),
              child: Text(
                'DETALHES DO RECURSO: ${resource.nome}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),

            // CONTEÚDO
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 900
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
                      children: groups.entries.map((group) {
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

            // RODAPÉ
            Container(
              width: double.infinity,
              color: const Color(0xFFB8D0FF),
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 26,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 162,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2D418C),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Fechar',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFEAEAEA),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),

          LayoutBuilder(
            builder: (context, constraints) {
              const spacing = 5.0;
              final itemWidth = (constraints.maxWidth - spacing) / 2;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: fields.entries.map((field) {
                  return SizedBox(
                    width: itemWidth,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            field.key,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF4C4B4B),
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            field.value,
                            softWrap: true,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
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
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        minimumSize: const Size(0, 30),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.location_on_outlined,
            size: 18,
            color: Colors.white,
          ),
          SizedBox(width: 8),
          Text(
            'Localizar no mapa',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _TableArrow extends StatelessWidget {
  const _TableArrow();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 13,
      height: 17,
      child: CustomPaint(
        painter: _TableArrowPainter(),
      ),
    );
  }
}

class _TableArrowPainter extends CustomPainter {
  const _TableArrowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(2, 1)
      ..lineTo(11, 8.5)
      ..lineTo(2, 16);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

extension on PainelEmergencyModel {
  Color get corGravidade => switch (gravidade.trim().toUpperCase()) {
    'VERMELHO' => const Color(0xFFE65B52),
    'AMARELO' => const Color(0xFFF0BE37),
    'VERDE' => const Color(0xFF4D9E61),
    'AZUL' => const Color(0xFF354A9F),
    _ => Colors.grey,
  };
}