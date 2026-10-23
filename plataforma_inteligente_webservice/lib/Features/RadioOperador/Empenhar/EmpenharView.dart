import 'package:flutter/material.dart';

import '../../../DesingSystem/Components/Color/AppColors.dart';
import '../../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../../DesingSystem/Components/Map/MapPlaceholder.dart';
import '../PainelPrincipal/Models/PainelEmergencyModel.dart';
import '../PainelPrincipal/Models/PainelResourceModel.dart';
import 'EmergencyDetailsTile.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Buttons/ActionFormButton.dart';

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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // BOTÃO VOLTAR E NÚMERO DA EMERGÊNCIA
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            crossAxisAlignment:
                                CrossAxisAlignment.center,
                            children: [
                              TextButton.icon(
                                onPressed: () =>
                                    Navigator.of(context).maybePop(),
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
                                    decoration:
                                        TextDecoration.underline,
                                    decorationColor:
                                        Color(0xFF2D418C),
                                  ),
                                ),
                                style: TextButton.styleFrom(
                                  foregroundColor:
                                      const Color(0xFF2D418C),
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
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.stretch,
                              children: [
                                // TÍTULO E BOTÃO EMPENHAR
                                Row(
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        'Empenhar recurso',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 20,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),

                                    ActionFormButton(
                                      label: 'Empenhar',
                                      backgroundColor: const Color(0xFF354A9F),
                                      foregroundColor: Colors.white,
                                      onPressed: _selectedResource == null
                                          ? null
                                          : () => Navigator.pop(
                                                context,
                                                _selectedResource,
                                              ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 20),

                                // RECURSOS, MAPA E EMERGÊNCIA
                                LayoutBuilder(
                                  builder:
                                      (context, contentConstraints) {
                                    if (contentConstraints.maxWidth <
                                        850) {
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          _buildResourcesCard(
                                            availableResources,
                                          ),

                                          const SizedBox(height: 12),

                                          const MapPlaceholder(
                                            height: 220,
                                          ),

                                          const SizedBox(height: 16),

                                          _buildEmergencyCard(emergency),
                                        ],
                                      );
                                    }

                                    return Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Column(
                                            children: [
                                              _buildResourcesCard(
                                                availableResources,
                                              ),

                                              const SizedBox(height: 12),

                                              const MapPlaceholder(
                                                height: 220,
                                              ),
                                            ],
                                          ),
                                        ),

                                        const SizedBox(width: 20),

                                        Expanded(
                                          flex: 2,
                                          child:
                                              _buildEmergencyCard(
                                            emergency,
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),

                                const SizedBox(height: 16),

                                // DETALHES DA EMERGÊNCIA
                                EmergencyDetailsTile(
                                  emergency: emergency,
                                ),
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
                    recurso: 'Recurso',
                    tipo: 'Tipo',
                    estadoSaude: 'Saúde',
                    distancia: 'Distância aprox.',
                    isHeading: true,
                  ),
                  for (final resource in resources)
                    _ResourceRow(
                      recurso: resource.nome,
                      tipo: resource.tipo,
                      estadoSaude: resource.estadoSaude,
                      distancia: resource.distanciaAproximada,
                      isSelected: _selectedResource?.nome == resource.nome,
                      onSelect: () {
                        setState(() {
                          if (_selectedResource?.nome == resource.nome) {
                            _selectedResource = null;
                          } else {
                            _selectedResource = resource;
                          }
                        });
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
          _DetailRow('Recurso solicitado', emergency.recursoSolicitado),
          _DetailRow('Município', emergency.municipio),
          _DetailRow('Bairro', emergency.bairro),
          _DetailRow('Logradouro', emergency.logradouro),
          _DetailRow('Número', emergency.numeroEndereco),
          _DetailRow(
            'Ponto de referência do local',
            emergency.pontoReferenciaLocal,
          ),
          _DetailRow(
            'Avenida próxima conhecida',
            emergency.avenidaProximaConhecida,
          ),
          _DetailRow(
            'Ponto de referência na avenida para acessar o local',
            emergency.pontoReferenciaAvenida,
          ),
          _DetailRow('Gravidade', emergency.nivelGravidade),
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
  final String recurso;
  final String tipo;
  final String estadoSaude;
  final String distancia;
  final bool isHeading;
  final bool isSelected;
  final VoidCallback? onSelect;

  const _ResourceRow({
    required this.recurso,
    required this.tipo,
    required this.estadoSaude,
    required this.distancia,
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
              child: isHeading
                  ? const SizedBox.shrink()
                  : Radio<bool>(
                      value: true,
                      groupValue: isSelected ? true : null,
                      onChanged: onSelect == null
                          ? null
                          : (_) => onSelect!(),
                      activeColor: const Color(0xFF30479A),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: const VisualDensity(
                        horizontal: -4,
                        vertical: -4,
                      ),
                    ),
            ),
            Expanded(
              flex: 3,
              child: _ResourceCell(
                recurso,
                color: isHeading ? headingColor : textColor,
                bold: isHeading,
              ),
            ),
            Expanded(
              flex: 2,
              child: _ResourceCell(
                tipo,
                color: isHeading ? headingColor : textColor,
                bold: isHeading,
              ),
            ),
            Expanded(
              flex: 2,
              child: _ResourceCell(
                estadoSaude,
                color: isHeading ? headingColor : textColor,
                bold: isHeading,
              ),
            ),
            Expanded(
              flex: 3,
              child: _ResourceCell(
                distancia,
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
            child: Text(
              value,
              style: const TextStyle(fontSize: 10),
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}
