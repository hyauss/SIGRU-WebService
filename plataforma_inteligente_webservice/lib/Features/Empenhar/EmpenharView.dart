import 'package:flutter/material.dart';

import '../../DesingSystem/Components/Color/AppColors.dart';
import '../../DesingSystem/Components/Header/SigruHeader.dart';
import '../PainelPrincipal/Models/PainelEmergencyModel.dart';
import '../PainelPrincipal/Models/PainelResourceModel.dart';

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
          Container(
            height: 26,
            width: double.infinity,
            alignment: Alignment.center,
            color: Colors.black,
            child: const Text(
              'Tela “Empenhar”',
              style: TextStyle(color: Colors.white, fontSize: 11),
            ),
          ),
          SigruHeader(
            onLogout: () => Navigator.pushReplacementNamed(context, '/'),
          ),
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
                            _buildDetailsCard(emergency),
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
                    status: 'Status',
                    location: 'Município',
                    isHeading: true,
                  ),
                  for (final resource in resources)
                    InkWell(
                      onTap: () {
                        setState(() => _selectedResource = resource);
                      },
                      child: _ResourceRow(
                        resource: resource.name,
                        status: resource.status,
                        location: resource.location,
                        isSelected: _selectedResource?.name == resource.name,
                      ),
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

  Widget _buildDetailsCard(PainelEmergencyModel emergency) {
    return ExpansionTile(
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
        'Detalhes da emergência',
        style: TextStyle(fontSize: 12),
      ),
      childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      children: [
        _DetailRow('Número', emergency.number),
        _DetailRow('Município', emergency.city),
        _DetailRow('Bairro', emergency.neighborhood),
        _DetailRow('Gravidade', emergency.severity),
        _DetailRow('Descrição', emergency.nickname),
      ],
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
  final String status;
  final String location;
  final bool isHeading;
  final bool isSelected;

  const _ResourceRow({
    required this.resource,
    required this.status,
    required this.location,
    this.isHeading = false,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontSize: isHeading ? 10 : 11,
      color: isHeading ? AppColors.textSecondary : Colors.black87,
      fontWeight: isHeading ? FontWeight.w600 : FontWeight.normal,
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFF0F3FF) : null,
        border: const Border(top: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          if (!isHeading)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                size: 17,
                color: isSelected ? const Color(0xFF30479A) : Colors.black87,
              ),
            )
          else
            const SizedBox(width: 23),
          Expanded(flex: 2, child: Text(resource, style: textStyle)),
          Expanded(child: Text(status, style: textStyle)),
          Expanded(child: Text(location, style: textStyle)),
          const Icon(Icons.chevron_right, size: 17),
        ],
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
