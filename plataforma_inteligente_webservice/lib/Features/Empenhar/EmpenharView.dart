import 'package:flutter/material.dart';

import '../../DesingSystem/Components/Color/AppColors.dart';
import '../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../DesingSystem/Components/Map/MapPlaceholder.dart';
import '../PainelPrincipal/Models/PainelEmergencyModel.dart';
import '../PainelPrincipal/Models/PainelResourceModel.dart';
import 'EmergencyDetailsTile.dart';

class EmpenharView extends StatefulWidget {
  final PainelEmergencyModel emergency;
  final List<PainelResourceModel> resources;

  const EmpenharView({
    super.key,
    required this.emergency,
    required this.resources,
  });

  @override
  State<EmpenharView> createState() => _EmpenharViewState();
}

class _EmpenharViewState extends State<EmpenharView> {
  PainelResourceModel? _selectedResource;

  List<PainelResourceModel> get _availableResources =>
      widget.resources
          .where((resource) => resource.status == 'Disponível')
          .toList();

  @override
  Widget build(BuildContext context) {
    final emergency = widget.emergency;
    final availableResources = _availableResources;

    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: Column(
        children: [
          // SigruHeader(
          //   onLogout: () => Navigator.pushReplacementNamed(context, '/'),
          // ),
          const SigruHeader(),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final horizontalPadding =
                    constraints.maxWidth < 700 ? 12.0 : 36.0;
                return SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 16,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1450),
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
                                TextButton.icon(
                                  onPressed: () => Navigator.pop(context),
                                  icon: const Icon(Icons.arrow_back, size: 16),
                                  label: const Text('Voltar'),
                                ),
                                const Spacer(),
                                Flexible(
                                  child: Text(
                                    'Número da emergência: ${emergency.number}',
                                    style: const TextStyle(fontSize: 11),
                                    textAlign: TextAlign.end,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Empenhar recurso',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                FilledButton(
                                  onPressed:
                                      _selectedResource == null
                                          ? null
                                          : () => Navigator.pop(
                                            context,
                                            _selectedResource,
                                          ),
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFF30479A),
                                  ),
                                  child: const Text('Empenhar'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            LayoutBuilder(
                              builder: (context, contentConstraints) {
                                if (contentConstraints.maxWidth < 850) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      _buildResourcesCard(availableResources),
                                      const SizedBox(height: 12),
                                      const MapPlaceholder(height: 220),
                                      const SizedBox(height: 16),
                                      _buildEmergencyCard(emergency),
                                    ],
                                  );
                                }
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Column(
                                        children: [
                                          _buildResourcesCard(
                                            availableResources,
                                          ),
                                          const SizedBox(height: 12),
                                          const MapPlaceholder(height: 220),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 20),
                                    Expanded(
                                      flex: 2,
                                      child: _buildEmergencyCard(emergency),
                                    ),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 16),
                            EmergencyDetailsTile(
                              emergency: emergency,
                            ),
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

  Widget _buildResourcesCard(List<PainelResourceModel> resources) {
    return _SectionCard(
      title: 'Recursos disponíveis',
      child:
          resources.isEmpty
              ? const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'Não há recursos disponíveis para esta emergência.',
                ),
              )
              : Column(
                children: [
                  const _ResourceRow(
                    resource: 'Recurso',
                    type: 'Tipo',
                    health: 'Saúde',
                    distance: 'Distância aprox.',
                    isHeading: true,
                  ),
                  for (final resource in resources)
                    _ResourceRow(
                      resource: resource.name,
                      type: resource.type,
                      health: resource.health,
                      distance: resource.approximateDistance,
                      isSelected: _selectedResource?.name == resource.name,
                      onSelect: () {
                        setState(() => _selectedResource = resource);
                      },
                    ),
                ],
              ),
    );
  }

  Widget _buildEmergencyCard(PainelEmergencyModel emergency) {
    return _SectionCard(
      title: 'Emergência',
      child: Column(
        children: [
          _DetailRow('Recurso solicitado', emergency.resource),
          _DetailRow('Município', emergency.city),
          _DetailRow('Bairro', emergency.neighborhood),
          _DetailRow('Número', emergency.number),
          _DetailRow('Apelido', emergency.nickname),
          _DetailRow('Gravidade', emergency.severity),
        ],
      ),
    );
  }

}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 2, bottom: 10),
            child: Text(
              title,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _ResourceRow extends StatelessWidget {
  final String resource;
  final String type;
  final String health;
  final String distance;
  final bool isHeading;
  final bool isSelected;
  final VoidCallback? onSelect;

  const _ResourceRow({
    required this.resource,
    required this.type,
    required this.health,
    required this.distance,
    this.isHeading = false,
    this.isSelected = false,
    this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final headingColor = AppColors.textSecondary;
    final textColor = Colors.black87;

    return InkWell(
      onTap: isHeading ? null : onSelect,
      child: Container(
        constraints: const BoxConstraints(minHeight: 28),
        padding: const EdgeInsets.symmetric(vertical: 3),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF0F3FF) : null,
          border: const Border(top: BorderSide(color: Color(0xFFF0F0F0))),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 28,
              child:
                  isHeading
                      ? const SizedBox.shrink()
                      : Checkbox(
                        value: isSelected,
                        onChanged: onSelect == null ? null : (_) => onSelect!(),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: const VisualDensity(
                          horizontal: -4,
                          vertical: -4,
                        ),
                        side: const BorderSide(color: Colors.black87, width: 1),
                        activeColor: const Color(0xFF30479A),
                      ),
            ),
            Expanded(
              flex: 3,
              child: _ResourceCell(
                resource,
                color: isHeading ? headingColor : textColor,
                bold: isHeading,
              ),
            ),
            Expanded(
              flex: 2,
              child: _ResourceCell(
                type,
                color: isHeading ? headingColor : textColor,
                bold: isHeading,
              ),
            ),
            Expanded(
              flex: 2,
              child: _ResourceCell(
                health,
                color: isHeading ? headingColor : textColor,
                bold: isHeading,
              ),
            ),
            Expanded(
              flex: 3,
              child: _ResourceCell(
                distance,
                color: isHeading ? headingColor : textColor,
                bold: isHeading,
              ),
            ),
            if (isHeading)
              const SizedBox(width: 112)
            else
              SizedBox(
                width: 112,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: null,
                    icon: const Icon(Icons.location_on_outlined, size: 11),
                    label: const Text('Localizar no mapa'),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.black,
                      disabledForegroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      minimumSize: const Size(0, 22),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),
            SizedBox(
              width: 24,
              child: Icon(
                Icons.chevron_right,
                size: 19,
                color: isHeading ? headingColor : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResourceCell extends StatelessWidget {
  final String text;
  final Color color;
  final bool bold;

  const _ResourceCell(this.text, {required this.color, required this.bold});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: bold ? 10 : 11,
          color: color,
          fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 7),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Text(value, style: const TextStyle(fontSize: 10)),
          ),
        ],
      ),
    );
  }
}
