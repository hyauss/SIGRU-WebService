import 'package:flutter/material.dart';

import '../../../DesingSystem/Components/Color/AppColors.dart';
import '../../../DesingSystem/Components/Header/SigruHeader.dart';
import '../../../DesingSystem/Components/Map/MapPlaceholder.dart';
import '../PainelPrincipal/Models/PainelEmergencyModel.dart';
import '../PainelPrincipal/Models/PainelResourceModel.dart';
import '../Services/AmbulanciaSaudeService.dart';
import 'EmergencyDetailsTile.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Buttons/ActionFormButton.dart';

import '../PainelPrincipal/PainelPrincipalView.dart';

import 'package:latlong2/latlong.dart' show Distance, LengthUnit, LatLng;
import '../../../DesingSystem/Components/Map/MapSearchService.dart';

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
  final GlobalKey _mapKey = GlobalKey();
  int _mapFocusTrigger = 0;

  LatLng? _coordenadasEmergencia;

  @override
  void initState() {
    super.initState();
    _buscarCoordenadasEmergencia();
  }

  Future<void> _buscarCoordenadasEmergencia() async {
    // Primeiro tenta utilizar as coordenadas já cadastradas.
    final coordenadasDiretas = widget.emergency.coordinates;

    if (coordenadasDiretas != null) {
      setState(() {
        _coordenadasEmergencia = coordenadasDiretas;
      });
      return;
    }

    // Se não houver coordenadas, pesquisa pelo endereço.
    final endereco = widget.emergency.fullAddress;

    if (endereco.isEmpty) return;

    try {
      final resultados = await MapSearchService.searchAddress(endereco);

      if (!mounted) return;

      if (resultados.isNotEmpty && resultados.first.coordinates != null) {
        setState(() {
          _coordenadasEmergencia = resultados.first.coordinates;
        });
      }
    } catch (e) {
      debugPrint('[DISTÂNCIA] Erro ao buscar endereço: $e');
    }
  }

  List<PainelResourceModel> get _availableResources =>
      widget.resources
          .where((resource) => resource.status == 'Disponível')
          .toList();

  String _calcularDistanciaAproximada(PainelResourceModel resource) {
    final coordenadasAmbulancia = MapPlaceholder.parseCoordinates(resource);
    final coordenadasEmergencia = _coordenadasEmergencia;

    if (coordenadasAmbulancia == null || coordenadasEmergencia == null) {
      return '—';
    }

    final distancia = const Distance().as(
      LengthUnit.Kilometer,
      coordenadasAmbulancia,
      coordenadasEmergencia,
    );

    if (distancia < 1) {
      return '${(distancia * 1000).round()} m';
    }

    return '${distancia.toStringAsFixed(1).replaceAll('.', ',')} km';
  }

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

                                          _buildMap(availableResources),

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

                                              _buildMap(availableResources),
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
      _selectedResource = resource;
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

  void _locateEmergencyOnMap() {
    setState(() {
      _selectedResource = null;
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

  Widget _buildMap(List<PainelResourceModel> resources) {
    return Container(
      key: _mapKey,
      child: MapPlaceholder(
        height: 220,
        resources: resources,
        emergencies: [widget.emergency],
        focusedEmergency: widget.emergency,
        focusedResource: _selectedResource,
        focusTrigger: _mapFocusTrigger,
        onResourceTap: (resource) {
          setState(() {
            _selectedResource = resource;
          });
        },
      ),
    );
  }

  Widget _buildResourcesCard(List<PainelResourceModel> resources) {
    return _SectionCard(
      title: 'Recursos disponíveis',
      child: resources.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                'Não há recursos disponíveis para esta emergência.',
              ),
            )
          : LayoutBuilder(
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
                      showCheckboxColumn: false,
                      columns: const [
                        DataColumn(
                          label: SizedBox(width: 28),
                        ),
                        DataColumn(
                          label: _EmpenharTableHeading('Recurso'),
                        ),
                        DataColumn(
                          label: _EmpenharTableHeading('Tipo'),
                        ),
                        DataColumn(
                          label: _EmpenharTableHeading('Saúde'),
                        ),
                        DataColumn(
                          label: _EmpenharTableHeading(
                            'Distância aprox.',
                          ),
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
                        final isSelected =
                            _selectedResource?.nome == resource.nome;

                        final canSelect =
                            _selectedResource == null || isSelected;

                        void toggleSelection() {
                          if (!canSelect) return;

                          setState(() {
                            _selectedResource =
                                isSelected ? null : resource;
                          });
                        }

                        void openDetails() {
                          abrirDetalhesAmbulancia(context, resource);
                        }

                        return DataRow(
                          color: WidgetStateProperty.resolveWith<Color?>(
                            (states) => isSelected
                                ? const Color(0xFFF0F3FF)
                                : null,
                          ),
                          cells: [
                            DataCell(
                              SizedBox(
                                width: 28,
                                child: Checkbox(
                                  value: isSelected,
                                  onChanged: canSelect
                                      ? (_) => toggleSelection()
                                      : null,
                                  activeColor:
                                      const Color(0xFF30479A),
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: const VisualDensity(
                                    horizontal: -4,
                                    vertical: -4,
                                  ),
                                ),
                              ),
                            ),
                            DataCell(
                              _EmpenharTableText(resource.nome),
                            ),
                            DataCell(
                              _EmpenharTableText(resource.tipo),
                            ),
                            DataCell(
                              _EmpenharTableText(resource.estadoSaude),
                            ),
                            DataCell(
                              _EmpenharTableText(
                                _calcularDistanciaAproximada(resource),
                              ),
                            ),
                            DataCell(
                              TextButton(
                                onPressed: () => _locateResourceOnMap(resource),
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  minimumSize: const Size(0, 30),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(8),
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
                              ),
                            ),
                            DataCell(
                              const Align(
                                alignment: Alignment.centerRight,
                                child: _TableArrow(),
                              ),
                              onTap: openDetails,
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

  Widget _buildEmergencyCard(PainelEmergencyModel emergency) {
    return _SectionCard(
      title: 'Emergência',
      trailing: TextButton.icon(
        onPressed: _locateEmergencyOnMap,
        icon: const Icon(
          Icons.location_on_outlined,
          size: 18,
          color: Colors.white,
        ),
        label: const Text(
          'Localizar no mapa',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: Colors.white,
          ),
        ),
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
      ),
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
          _DetailRow('Gravidade', emergency.nivelGravidade, isLast: true,),
        ],
      ),
    );
  }

}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final Widget child;

  const _SectionCard({required this.title, this.trailing, required this.child});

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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
          ),
          child,
        ],
      ),
    );
  }
}


class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;

  const _DetailRow(this.label, this.value, {this.isLast = false});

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
            child: Text(
              value,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmpenharTableHeading extends StatelessWidget {
  final String text;

  const _EmpenharTableHeading(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: 'Inter',
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Color(0xFF828282),
      ),
    );
  }
}

class _EmpenharTableText extends StatelessWidget {
  final String text;

  const _EmpenharTableText(this.text);

  @override
  Widget build(BuildContext context) {
    Color textColor = Colors.black;
    FontWeight fontWeight = FontWeight.w400;

    if (text.endsWith('%')) {
      final clean = text.replaceAll('%', '').replaceAll(',', '.').trim();
      final score = double.tryParse(clean);
      if (score != null) {
        textColor = AmbulanciaSaudeService.getSaudeGradienteColor(score);
        fontWeight = FontWeight.w600;
      }
    } else if (text.contains('N/A') || text.contains('Sem dados')) {
      textColor = const Color(0xFF6B7280);
      fontWeight = FontWeight.w500;
    }

    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: 13,
        fontWeight: fontWeight,
        color: textColor,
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