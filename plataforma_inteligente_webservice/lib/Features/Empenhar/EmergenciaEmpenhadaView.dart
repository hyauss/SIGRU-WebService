import 'package:flutter/material.dart';

import '../../DesingSystem/Components/Color/AppColors.dart';
import '../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../DesingSystem/Components/Map/MapPlaceholder.dart';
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
                      child: Container(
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
                            Row(
                              children: [
                                IconButton(
                                  tooltip: 'Voltar ao painel',
                                  onPressed: () => Navigator.pop(context),
                                  icon: const Icon(Icons.arrow_back),
                                ),
                                const SizedBox(width: 4),
                                const Expanded(
                                  child: Text(
                                    'Emergência empenhada',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            LayoutBuilder(
                              builder: (context, panelConstraints) {
                                if (panelConstraints.maxWidth < 760) {
                                  return Column(
                                    children: [
                                      _buildMapCard(),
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
                                      child: _buildMapCard(),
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

  Widget _buildMapCard() {
    return _InfoCard(
      title: 'Mapa',
      child: const MapPlaceholder(),
    );
  }

  Widget _buildAssignmentCard(
    PainelEmergencyModel emergency,
    PainelResourceModel resource,
  ) {
    return _InfoCard(
      title: 'Detalhes do empenho',
      trailing: TextButton.icon(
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
      ),
      child: Column(
        children: [
          _SummaryRow('Recurso empenhado', resource.name),
          _SummaryRow('Status do recurso', resource.status),
          _SummaryRow('Gravidade', emergency.severity),
          _SummaryRow('Município', emergency.city),
          _SummaryRow('Bairro', emergency.neighborhood),
        ],
      ),
    );
  }

  Widget _buildResourceDetailsTile(PainelResourceModel resource) {
    return ExpansionTile(
      initiallyExpanded: true,
      tilePadding: const EdgeInsets.symmetric(horizontal: 12),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.textSecondary),
        borderRadius: BorderRadius.circular(6),
      ),
      collapsedShape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.textSecondary),
        borderRadius: BorderRadius.circular(6),
      ),
      title: const Text(
        'Detalhes do recurso',
        style: TextStyle(fontSize: 12),
      ),
      childrenPadding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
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
            final unavailable = 'Não informado';

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Diagnóstico e Monitoramento',
                    fields: {
                      'Falhas': unavailable,
                      'Testes': unavailable,
                      'Emissão': unavailable,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Segurança do Veículo',
                    fields: {
                      'Airbag': unavailable,
                      'Estabilidade': unavailable,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Sistema Elétrico',
                    fields: {'Bateria': unavailable},
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Condições e Temperaturas',
                    fields: {
                      'Temp. Arref.': unavailable,
                      'Temp. Óleo': unavailable,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Combustível e Alimentação',
                    fields: {
                      'Combustível': unavailable,
                      'Pressão Comb.': unavailable,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Desempenho do Motor',
                    fields: {
                      'RPM': unavailable,
                      'Velocidade': unavailable,
                      'Fluxo de ar entrada': unavailable,
                      'Acelerador': unavailable,
                      'Pressão coletor': unavailable,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Identificação do Veículo',
                    fields: {
                      'Recurso': resource.name,
                      'VIN': unavailable,
                      'Placa': unavailable,
                    },
                  ),
                ),
                SizedBox(
                  width: itemWidth,
                  child: _ResourceCategoryCard(
                    title: 'Localização',
                    fields: {
                      'Latitude': unavailable,
                      'Longitude': unavailable,
                      'Município': resource.location,
                      'Endereço': unavailable,
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ],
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
                fields.entries
                    .map(
                      (field) => _ResourceDataField(
                        title: field.key,
                        value: field.value,
                      ),
                    )
                    .toList(),
          ),
        ],
      ),
    );
  }
}

class _ResourceDataField extends StatelessWidget {
  final String title;
  final String value;

  const _ResourceDataField({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 60),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 8,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 3),
          Text(value, style: const TextStyle(fontSize: 9)),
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
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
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
