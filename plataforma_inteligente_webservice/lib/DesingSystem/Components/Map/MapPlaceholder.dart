import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../Features/RadioOperador/PainelPrincipal/Models/PainelResourceModel.dart';
import '../Color/AppColors.dart';

class MapPlaceholder extends StatefulWidget {
  final double height;
  final List<PainelResourceModel> resources;
  final PainelResourceModel? focusedResource;
  final int focusTrigger;
  final ValueChanged<PainelResourceModel>? onResourceTap;
  final VoidCallback? onRefresh;

  const MapPlaceholder({
    super.key,
    this.height = 270,
    this.resources = const [],
    this.focusedResource,
    this.focusTrigger = 0,
    this.onResourceTap,
    this.onRefresh,
  });

  static LatLng? parseCoordinates(PainelResourceModel resource) {
    final rawLat = resource.latitude.trim().replaceAll(',', '.');
    final rawLng = resource.longitude.trim().replaceAll(',', '.');

    final lat = double.tryParse(rawLat);
    final lng = double.tryParse(rawLng);

    if (lat == null || lng == null) return null;
    if (lat == 0.0 && lng == 0.0) return null;
    if (lat < -90 || lat > 90 || lng < -180 || lng > 180) return null;

    return LatLng(lat, lng);
  }

  @override
  State<MapPlaceholder> createState() => _MapPlaceholderState();
}

class _MapPlaceholderState extends State<MapPlaceholder> {
  static const LatLng _defaultCenter = LatLng(-23.5505, -46.6333);
  static const double _defaultZoom = 12.0;
  static const double _focusZoom = 16.0;

  final MapController _mapController = MapController();
  bool _isMapReady = false;
  bool _hasInitialFit = false;

  List<_ResourceMarkerData> get _validMarkers {
    final result = <_ResourceMarkerData>[];
    for (final resource in widget.resources) {
      final point = MapPlaceholder.parseCoordinates(resource);
      if (point != null) {
        result.add(_ResourceMarkerData(resource: resource, point: point));
      }
    }
    return result;
  }

  @override
  void didUpdateWidget(covariant MapPlaceholder oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!_isMapReady) return;

    final focusTriggered = widget.focusTrigger != oldWidget.focusTrigger;
    final focusedChanged =
        widget.focusedResource?.nome != oldWidget.focusedResource?.nome;

    if ((focusTriggered || focusedChanged) && widget.focusedResource != null) {
      final targetPoint =
          MapPlaceholder.parseCoordinates(widget.focusedResource!);
      if (targetPoint != null) {
        _mapController.move(targetPoint, _focusZoom);
        return;
      }
    }

    // Se a ambulância em foco teve sua posição atualizada, acompanha no mapa
    if (widget.focusedResource != null) {
      final updatedFocused = widget.resources.where(
        (r) => r.nome == widget.focusedResource!.nome,
      );
      if (updatedFocused.isNotEmpty) {
        final newPoint = MapPlaceholder.parseCoordinates(updatedFocused.first);
        final oldFocused = oldWidget.resources.where(
          (r) => r.nome == widget.focusedResource!.nome,
        );
        final oldPoint =
            oldFocused.isNotEmpty
                ? MapPlaceholder.parseCoordinates(oldFocused.first)
                : null;

        if (newPoint != null &&
            oldPoint != null &&
            (newPoint.latitude != oldPoint.latitude ||
                newPoint.longitude != oldPoint.longitude)) {
          _mapController.move(newPoint, _mapController.camera.zoom);
        }
      }
    }

    // Faz o ajuste inicial quando os recursos carregam pela primeira vez
    if (!_hasInitialFit && _validMarkers.isNotEmpty) {
      _hasInitialFit = true;
      _fitAllMarkers();
    }
  }

  void _onMapReady() {
    _isMapReady = true;

    if (widget.focusedResource != null) {
      final point = MapPlaceholder.parseCoordinates(widget.focusedResource!);
      if (point != null) {
        _hasInitialFit = true;
        _mapController.move(point, _focusZoom);
        return;
      }
    }

    if (_validMarkers.isNotEmpty) {
      _hasInitialFit = true;
      _fitAllMarkers();
    }
  }

  void _fitAllMarkers() {
    if (!_isMapReady) return;
    final markers = _validMarkers;
    if (markers.isEmpty) return;

    if (markers.length == 1) {
      _mapController.move(markers.first.point, 14.0);
      return;
    }

    final points = markers.map((m) => m.point).toList();
    final bounds = LatLngBounds.fromPoints(points);

    // Se todas estiverem exatamente na mesma coordenada
    if (bounds.north == bounds.south && bounds.east == bounds.west) {
      _mapController.move(points.first, 14.0);
      return;
    }

    _mapController.fitCamera(
      CameraFit.bounds(
        bounds: bounds,
        padding: const EdgeInsets.all(48),
        maxZoom: 15.0,
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Disponível':
        return const Color(0xFF336017);
      case 'Em deslocamento até emergência':
      case 'Em deslocamento até o hospital':
        return const Color(0xFF255096);
      case 'Aguardando empenho':
      case 'Aguardando instruções do MR':
      case 'Aguardando vaga no hospital':
      case 'Aguardando liberação do RO':
      case 'Aguardando confirmação da ambulância':
        return const Color(0xFFBE8E35);
      case 'Realizando triagem':
      case 'Realizando tratamento no local':
      case 'Realizando passagem do caso':
        return const Color(0xFF7E2E97);
      case 'Reabastecendo materiais':
        return const Color(0xFFC24193);
      case 'Abandono de cena':
      case 'ABANDONO_CENA':
        return const Color(0xFFAA2527);
      case 'Indisponível':
      default:
        return const Color(0xFF616161);
    }
  }

  @override
  Widget build(BuildContext context) {
    final markers = _validMarkers;
    final initialCenter =
        widget.focusedResource != null
            ? (MapPlaceholder.parseCoordinates(widget.focusedResource!) ??
                (markers.isNotEmpty ? markers.first.point : _defaultCenter))
            : (markers.isNotEmpty ? markers.first.point : _defaultCenter);

    return Container(
      width: double.infinity,
      height: widget.height,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F1EF),
        border: Border.all(color: AppColors.borderGrey),
        borderRadius: BorderRadius.circular(6),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: initialCenter,
              initialZoom: _defaultZoom,
              onMapReady: _onMapReady,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName:
                    'com.sigru.plataforma_inteligente_webservice',
              ),
              MarkerLayer(
                markers:
                    markers.map((item) {
                      final isFocused =
                          widget.focusedResource?.nome == item.resource.nome;
                      final badgeColor = _statusColor(item.resource.status);

                      return Marker(
                        point: item.point,
                        width: 120,
                        height: 68,
                        alignment: Alignment.topCenter,
                        child: GestureDetector(
                          onTap: () {
                            widget.onResourceTap?.call(item.resource);
                            _mapController.move(item.point, _focusZoom);
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      isFocused ? Colors.black : Colors.white,
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color:
                                        isFocused ? Colors.black : badgeColor,
                                    width: 1.5,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 3,
                                      offset: Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: Text(
                                  item.resource.nome,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color:
                                        isFocused ? Colors.white : Colors.black,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 3),
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: isFocused ? 36 : 30,
                                height: isFocused ? 36 : 30,
                                decoration: BoxDecoration(
                                  color: badgeColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color:
                                        isFocused
                                            ? Colors.black
                                            : Colors.white,
                                    width: isFocused ? 2.5 : 2.0,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black38,
                                      blurRadius: 4,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.local_shipping,
                                  size: isFocused ? 18 : 15,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ],
          ),

          // Controles do mapa ( canto superior direito )
          Positioned(
            top: 8,
            right: 8,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _MapControlButton(
                  icon: Icons.add,
                  tooltip: 'Aproximar',
                  onPressed: () {
                    if (!_isMapReady) return;
                    _mapController.move(
                      _mapController.camera.center,
                      (_mapController.camera.zoom + 1).clamp(3.0, 19.0),
                    );
                  },
                ),
                const SizedBox(height: 4),
                _MapControlButton(
                  icon: Icons.remove,
                  tooltip: 'Afastar',
                  onPressed: () {
                    if (!_isMapReady) return;
                    _mapController.move(
                      _mapController.camera.center,
                      (_mapController.camera.zoom - 1).clamp(3.0, 19.0),
                    );
                  },
                ),
                if (markers.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  _MapControlButton(
                    icon: Icons.fit_screen_outlined,
                    tooltip: 'Enquadrar todas as ambulâncias',
                    onPressed: _fitAllMarkers,
                  ),
                ],
                if (widget.onRefresh != null) ...[
                  const SizedBox(height: 4),
                  _MapControlButton(
                    icon: Icons.refresh,
                    tooltip: 'Atualizar posições',
                    onPressed: widget.onRefresh!,
                  ),
                ],
              ],
            ),
          ),

          // Indicador de ambulância selecionada/focada ( canto inferior esquerdo )
          if (widget.focusedResource != null)
            Positioned(
              left: 8,
              bottom: 8,
              right: 48,
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.borderGrey),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: _statusColor(widget.focusedResource!.status),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          '${widget.focusedResource!.nome} • ${widget.focusedResource!.status}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // Mensagem discreta caso nenhuma ambulância possua coordenadas válidas
          if (widget.resources.isNotEmpty && markers.isEmpty)
            Positioned(
              left: 8,
              top: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: AppColors.borderGrey),
                ),
                child: const Text(
                  'Nenhuma ambulância com coordenadas GPS ativas',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ResourceMarkerData {
  final PainelResourceModel resource;
  final LatLng point;

  const _ResourceMarkerData({required this.resource, required this.point});
}

class _MapControlButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const _MapControlButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 2,
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(6),
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 30,
            height: 30,
            child: Icon(icon, size: 18, color: Colors.black87),
          ),
        ),
      ),
    );
  }
}
