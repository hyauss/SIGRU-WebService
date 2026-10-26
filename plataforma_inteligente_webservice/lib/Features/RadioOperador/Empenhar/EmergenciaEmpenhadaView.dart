import 'package:flutter/material.dart';

import '../../../DesingSystem/Components/Badges/StatusBadge.dart';
import '../../../DesingSystem/Components/Color/AppColors.dart';
import '../../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../../DesingSystem/Components/Map/MapPlaceholder.dart';
import '../PainelPrincipal/Models/PainelEmergencyModel.dart';
import '../PainelPrincipal/Models/PainelResourceModel.dart';
import 'EmergencyDetailsTile.dart';

class EmergenciaEmpenhadaView extends StatefulWidget {
  final PainelEmergencyModel emergency;
  final PainelResourceModel resource;

  const EmergenciaEmpenhadaView({
    super.key,
    required this.emergency,
    required this.resource,
  });

  @override
  State<EmergenciaEmpenhadaView> createState() =>
      _EmergenciaEmpenhadaViewState();
}

class _EmergenciaEmpenhadaViewState extends State<EmergenciaEmpenhadaView> {
  final GlobalKey _mapKey = GlobalKey();
  int _mapFocusTrigger = 0;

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

  @override
  Widget build(BuildContext context) {
    final emergency = widget.emergency;
    final resource = widget.resource;

    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: Column(
        children: [
          const SigruHeader(),
          Expanded(
            child: LayoutBuilder(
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
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // BOTÃO VOLTAR E NÚMERO DA EMERGÊNCIA
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            TextButton.icon(
                              onPressed: () => Navigator.of(context).maybePop(),
                              icon: const Icon(
                                Icons.arrow_back,
                                size: 24,
                              ),
                              label: const Text(
                                'Voltar',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Color(0xFF2D418C),
                                ),
                              ),
                              style: TextButton.styleFrom(
                                foregroundColor: const Color(0xFF2D418C),
                                padding: EdgeInsets.zero,
                              ),
                            ),
                            Flexible(
                              child: Text(
                                'Número da emergência: ${emergency.numero}',
                                textAlign: TextAlign.end,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // CARD PRINCIPAL
                        Container(
                          padding: EdgeInsets.all(
                            constraints.maxWidth < 700 ? 14 : 24,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Text(
                                'Emergência empenhada',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),

                              const SizedBox(height: 20),

                              LayoutBuilder(
                                builder: (context, panelConstraints) {
                                  if (panelConstraints.maxWidth < 760) {
                                    return Column(
                                      children: [
                                        _buildMapCard(resource),
                                        const SizedBox(height: 16),
                                        _buildAssignmentCard(emergency, resource),
                                      ],
                                    );
                                  }

                                  return Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: _buildMapCard(resource),
                                      ),
                                      const SizedBox(width: 20),
                                      Expanded(
                                        flex: 2,
                                        child: _buildAssignmentCard(
                                          emergency,
                                          resource,
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),

                              const SizedBox(height: 16),

                              EmergencyDetailsTile(
                                emergency: emergency,
                              ),

                              const SizedBox(height: 12),

                              _buildResourceDetailsTile(resource),
                            ],
                          ),
                        ),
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

  Widget _buildMapCard(PainelResourceModel resource) {
    return _InfoCard(
      key: _mapKey,
      title: 'Mapa',
      child: MapPlaceholder(
        height: 270,
        resources: [resource],
        emergencies: [widget.emergency],
        focusedEmergency: widget.emergency,
        focusedResource: resource,
        focusTrigger: _mapFocusTrigger,
      ),
    );
  }

  Widget _buildAssignmentCard(
    PainelEmergencyModel emergency,
    PainelResourceModel resource,
  ) {
    return _InfoCard(
      title: 'Detalhes do empenho',
      trailing: TextButton.icon(
        onPressed: () => _locateResourceOnMap(resource),
        icon: const Icon(
          Icons.location_on_outlined,
          size: 18,
        ),
        label: const Text('Localizar no mapa'),
        style: TextButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.black,
          disabledForegroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          minimumSize: const Size(0, 30),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      child: Column(
        children: [
          _AssignmentDetailRow(
            label: 'Recurso empenhado',
            value: Text(resource.nome),
          ),
          _AssignmentDetailRow(
            label: 'Status do recurso',
            value: StatusBadge(status: resource.status),
          ),
          _AssignmentDetailRow(
            label: 'Gravidade',
            value: Text(emergency.nivelGravidade),
          ),
          _AssignmentDetailRow(
            label: 'Hospital/UPA',
            value: Text(emergency.hospitalUpa),
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildResourceDetailsTile(PainelResourceModel resource) {
    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent,
      ),
      child: ExpansionTile(
        initiallyExpanded: false,
        tilePadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        backgroundColor: Colors.white,
        collapsedBackgroundColor: Colors.white,
        iconColor: Colors.black,
        collapsedIconColor: Colors.black,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.borderGrey),
          borderRadius: BorderRadius.circular(6),
        ),
        collapsedShape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.borderGrey),
          borderRadius: BorderRadius.circular(6),
        ),
        title: const Text(
          'Detalhes do recurso',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final columns =
                constraints.maxWidth >= 900
                    ? 4
                    : constraints.maxWidth >= 560
                    ? 2
                    : 1;
            const spacing = 10.0;
            final itemWidth =
                (constraints.maxWidth - spacing * (columns - 1)) / columns;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Diagnóstico e Monitoramento',
                    fields: {
                      'Falhas': resource.falhas,
                      'Testes': resource.testes,
                      'Emissão': resource.emissao,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Segurança do Veículo',
                    fields: {
                      'Airbag': resource.airbag,
                      'Estabilidade': resource.estabilidade,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Sistema Elétrico',
                    fields: {'Bateria': resource.bateria},
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Condições e Temperaturas',
                    fields: {
                      'Temp. Arref.': resource.temperaturaArrefecimento,
                      'Temp. Óleo': resource.temperaturaOleo,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Combustível e Alimentação',
                    fields: {
                      'Combustível': resource.combustivel,
                      'Pressão Comb.': resource.pressaoCombustivel,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Desempenho do Motor',
                    fields: {
                      'RPM': resource.rpm,
                      'Velocidade': resource.velocidade,
                      'Fluxo de ar entrada': resource.fluxoArEntrada,
                      'Acelerador': resource.acelerador,
                      'Pressão coletor': resource.pressaoColetor,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Identificação do Veículo',
                    fields: {
                      'Recurso': resource.nome,
                      'VIN': resource.vin,
                      'Placa': resource.placa,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Localização',
                    fields: {
                      'Latitude': resource.latitude,
                      'Longitude': resource.longitude,
                      'Município': resource.localizacao,
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ],
      ),
    );
  }
}

class _ResourceCategoryCard extends StatelessWidget {
  final String title;
  final Map<String, String> fields;

  const _ResourceCategoryCard({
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
              final itemWidth =
                  (constraints.maxWidth - spacing) / 2;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: fields.entries.map((field) {
                  return SizedBox(
                    width: itemWidth,
                    child: _ResourceDataField(
                      title: field.key,
                      value: field.value,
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

class _ResourceDataField extends StatelessWidget {
  final String title;
  final String value;

  const _ResourceDataField({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
            title,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Color(0xFF4C4B4B),
            ),
          ),

          const SizedBox(height: 4),

          Text(
            value,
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
    );
  }
}

class _AssignmentDetailRow extends StatelessWidget {
  final String label;
  final Widget value;
  final bool isLast;

  const _AssignmentDetailRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(
                bottom: BorderSide(
                  color: Color(0xFFF0F0F0),
                ),
              ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF828282),
              ),
              softWrap: true,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            flex: 3,
            child: Align(
              alignment: Alignment.centerLeft,
              child: DefaultTextStyle(
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
                child: value,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? trailing;

  const _InfoCard({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderGrey),
        borderRadius: BorderRadius.circular(6),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String title;
  final String value;

  const _SummaryRow(this.title, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 7),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 10,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 10),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
