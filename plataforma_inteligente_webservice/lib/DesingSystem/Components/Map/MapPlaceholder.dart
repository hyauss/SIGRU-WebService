import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../Features/RadioOperador/PainelPrincipal/Models/PainelEmergencyModel.dart';
import '../../../Features/RadioOperador/PainelPrincipal/Models/PainelResourceModel.dart';
import '../Color/AppColors.dart';
import 'MapSearchService.dart';

class MapPlaceholder extends StatefulWidget {
  final double height;
  final List<PainelResourceModel> resources;
  final List<PainelEmergencyModel> emergencies;
  final PainelResourceModel? focusedResource;
  final PainelEmergencyModel? focusedEmergency;
  final int focusTrigger;
  final ValueChanged<PainelResourceModel>? onResourceTap;
  final ValueChanged<PainelEmergencyModel>? onEmergencyTap;
  final VoidCallback? onRefresh;

  const MapPlaceholder({
    super.key,
    this.height = 270,
    this.resources = const [],
    this.emergencies = const [],
    this.focusedResource,
    this.focusedEmergency,
    this.focusTrigger = 0,
    this.onResourceTap,
    this.onEmergencyTap,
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
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  bool _isMapReady = false;
  bool _hasInitialFit = false;

  Timer? _debounceTimer;
  bool _isSearchingAddress = false;
  bool _showSuggestions = false;
  List<MapSearchResult> _searchResults = [];
  MapSearchResult? _selectedSearchLocation;
  LatLng? _emergencyCoordinates;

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
  void initState() {
    super.initState();

    _searchFocusNode.addListener(() {
      if (!_searchFocusNode.hasFocus) {
        Future.delayed(const Duration(milliseconds: 250), () {
          if (mounted && !_searchFocusNode.hasFocus) {
            setState(() {
              _showSuggestions = false;
            });
          }
        });
      }
    });

    _resolveEmergencyCoordinates();
  }

  void _resolveEmergencyCoordinates() {
    if (widget.focusedEmergency == null) return;

    // 1. Se a emergência já tiver coordenadas diretas
    final directCoords = widget.focusedEmergency!.coordinates;
    if (directCoords != null) {
      _emergencyCoordinates = directCoords;
      if (_isMapReady && widget.focusedResource == null) {
        _mapController.move(_emergencyCoordinates!, _focusZoom);
      }
      return;
    }

    // 2. Tenta achar coordenadas via ambulância associada
    for (final r in widget.resources) {
      if (r.nome == widget.focusedEmergency!.recurso ||
          r.placa == widget.focusedEmergency!.recurso) {
        final coords = MapPlaceholder.parseCoordinates(r);
        if (coords != null) {
          _emergencyCoordinates = coords;
          if (_isMapReady && widget.focusedResource == null) {
            _mapController.move(_emergencyCoordinates!, _focusZoom);
          }
          return;
        }
      }
    }

    // 3. Tenta geocodificar o endereço da emergência
    final address = widget.focusedEmergency!.fullAddress;
    if (address.isNotEmpty) {
      MapSearchService.searchAddress(address).then((results) {
        if (!mounted) return;
        if (results.isNotEmpty && results.first.coordinates != null) {
          setState(() {
            _emergencyCoordinates = results.first.coordinates;
          });
          // Se o operador ainda não focou em uma ambulância específica, centraliza na emergência
          if (_isMapReady && widget.focusedResource == null) {
            _mapController.move(_emergencyCoordinates!, _focusZoom);
          }
        }
      });
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounceTimer?.cancel();

    final clean = query.trim();
    if (clean.isEmpty) {
      setState(() {
        _searchResults = [];
        _showSuggestions = false;
        _isSearchingAddress = false;
      });
      return;
    }

    final localMatches = MapSearchService.searchLocal(
      query: clean,
      resources: widget.resources,
      emergencies: widget.emergencies,
    );

    setState(() {
      _searchResults = localMatches;
      _showSuggestions = true;
    });

    if (clean.length >= 3) {
      setState(() {
        _isSearchingAddress = true;
      });

      _debounceTimer = Timer(const Duration(milliseconds: 400), () async {
        final addressMatches = await MapSearchService.searchAddress(clean);
        if (!mounted || _searchController.text.trim() != clean) return;

        setState(() {
          _searchResults = [...localMatches, ...addressMatches];
          _isSearchingAddress = false;
        });
      });
    } else {
      setState(() {
        _isSearchingAddress = false;
      });
    }
  }

  Future<void> _selectSearchResult(MapSearchResult item) async {
    _searchFocusNode.unfocus();
    setState(() {
      _showSuggestions = false;
      _searchController.text = item.title;
    });

    if (item.type == MapSearchResultType.ambulance && item.resource != null) {
      widget.onResourceTap?.call(item.resource!);
      final coords =
          item.coordinates ?? MapPlaceholder.parseCoordinates(item.resource!);
      if (coords != null && _isMapReady) {
        _mapController.move(coords, _focusZoom);
      }
      return;
    }

    if (item.type == MapSearchResultType.emergency && item.emergency != null) {
      widget.onEmergencyTap?.call(item.emergency!);

      LatLng? targetPoint = item.coordinates;

      if (targetPoint == null) {
        final addressQuery = item.emergency!.fullAddress;
        if (addressQuery.isNotEmpty) {
          final results = await MapSearchService.searchAddress(addressQuery);
          if (results.isNotEmpty && results.first.coordinates != null) {
            targetPoint = results.first.coordinates;
          }
        }
      }

      if (targetPoint != null) {
        setState(() {
          _selectedSearchLocation = MapSearchResult(
            type: MapSearchResultType.emergency,
            title: 'Ocorrência #${item.emergency!.numero}',
            subtitle: item.emergency!.apelido,
            coordinates: targetPoint,
            emergency: item.emergency,
          );
        });
        if (_isMapReady) {
          _mapController.move(targetPoint, _focusZoom);
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Não foi possível encontrar a coordenada exata da emergência #${item.emergency!.numero}.',
              ),
            ),
          );
        }
      }
      return;
    }

    if (item.type == MapSearchResultType.address && item.coordinates != null) {
      setState(() {
        _selectedSearchLocation = item;
      });
      if (_isMapReady) {
        _mapController.move(item.coordinates!, _focusZoom);
      }
    }
  }

  void _clearSearch() {
    _searchController.clear();
    _searchFocusNode.unfocus();
    setState(() {
      _searchResults = [];
      _showSuggestions = false;
      _isSearchingAddress = false;
      _selectedSearchLocation = null;
    });
  }

  @override
  void didUpdateWidget(covariant MapPlaceholder oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!_isMapReady) return;

    // Se mudou a emergência focada
    if (widget.focusedEmergency?.numero != oldWidget.focusedEmergency?.numero) {
      _resolveEmergencyCoordinates();
    }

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

    // Se o trigger disparou sem recurso selecionado, foca na emergência!
    if (focusTriggered && widget.focusedResource == null) {
      if (_emergencyCoordinates != null) {
        _mapController.move(_emergencyCoordinates!, _focusZoom);
        return;
      } else {
        _resolveEmergencyCoordinates();
      }
    }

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

    if (!_hasInitialFit) {
      if (widget.focusedResource == null && _emergencyCoordinates != null) {
        _hasInitialFit = true;
        _mapController.move(_emergencyCoordinates!, _focusZoom);
      } else if (_validMarkers.isNotEmpty) {
        _hasInitialFit = true;
        _fitAllMarkers();
      }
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

    // Se houver uma emergência focada e nenhuma ambulância selecionada ainda, centraliza na emergência!
    if (_emergencyCoordinates != null) {
      _hasInitialFit = true;
      _mapController.move(_emergencyCoordinates!, _focusZoom);
      return;
    }

    if (_validMarkers.isNotEmpty) {
      _hasInitialFit = true;
      _fitAllMarkers();
    }
  }

  void _fitAllMarkers() {
    if (!_isMapReady) return;
    final markers = _validMarkers;
    final allPoints = <LatLng>[
      ...markers.map((m) => m.point),
      if (_emergencyCoordinates != null) _emergencyCoordinates!,
    ];

    if (allPoints.isEmpty) return;

    if (allPoints.length == 1) {
      _mapController.move(allPoints.first, 14.0);
      return;
    }

    final bounds = LatLngBounds.fromPoints(allPoints);

    if (bounds.north == bounds.south && bounds.east == bounds.west) {
      _mapController.move(allPoints.first, 14.0);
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

  Color _gravityColor(String? gravity) {
    switch (gravity?.toUpperCase()) {
      case 'VERMELHO':
        return const Color(0xFFD32F2F);
      case 'AMARELO':
        return const Color(0xFFFBC02D);
      case 'VERDE':
        return const Color(0xFF388E3C);
      case 'AZUL':
        return const Color(0xFF1976D2);
      default:
        return const Color(0xFF757575);
    }
  }

  @override
  Widget build(BuildContext context) {
    final markers = _validMarkers;

    final initialCenter =
        widget.focusedResource != null
            ? (MapPlaceholder.parseCoordinates(widget.focusedResource!) ??
                (_emergencyCoordinates ??
                    (markers.isNotEmpty ? markers.first.point : _defaultCenter)))
            : (_emergencyCoordinates ??
                (markers.isNotEmpty ? markers.first.point : _defaultCenter));

    final hasTargetToFocus =
        widget.focusedResource != null || _emergencyCoordinates != null;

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
              initialZoom: hasTargetToFocus ? _focusZoom : _defaultZoom,
              onMapReady: _onMapReady,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName:
                    'com.sigru.plataforma_inteligente_webservice',
              ),
              MarkerLayer(
                markers: [
                  // Marcador da Emergência Focada (se houver)
                  if (_emergencyCoordinates != null)
                    Marker(
                      point: _emergencyCoordinates!,
                      width: 170,
                      height: 74,
                      alignment: Alignment.topCenter,
                      child: GestureDetector(
                        onTap: () {
                          _mapController.move(_emergencyCoordinates!, _focusZoom);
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
                                color: const Color(0xFF991B1B),
                                borderRadius: BorderRadius.circular(4),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black38,
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                widget.focusedEmergency != null
                                    ? '🚨 Emergência #${widget.focusedEmergency!.numero}'
                                    : '🚨 Local da Emergência',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Icon(
                              Icons.location_on,
                              size: 34,
                              color: Color(0xFFDC2626),
                            ),
                          ],
                        ),
                      ),
                    ),

                  // Marcadores das Ambulâncias
                  ...markers.map((item) {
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
                  }),

                  // Marcador de Local Pesquisado (Endereço avulso)
                  if (_selectedSearchLocation != null &&
                      _selectedSearchLocation!.coordinates != null &&
                      _selectedSearchLocation!.coordinates !=
                          _emergencyCoordinates)
                    Marker(
                      point: _selectedSearchLocation!.coordinates!,
                      width: 160,
                      height: 72,
                      alignment: Alignment.topCenter,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E293B),
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black38,
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Text(
                                    _selectedSearchLocation!.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedSearchLocation = null;
                                    });
                                  },
                                  child: const Icon(
                                    Icons.close,
                                    size: 12,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Icon(
                            Icons.location_pin,
                            size: 34,
                            color: Color(0xFF2563EB),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),

          // BARRA DE PESQUISA DO MAPA (Topo Esquerdo)
          Positioned(
            top: 8,
            left: 8,
            right: 48,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: Container(
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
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
                      children: [
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.search,
                          size: 18,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            focusNode: _searchFocusNode,
                            onChanged: _onSearchChanged,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12,
                              color: Colors.black87,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Buscar viatura, ocorrência ou rua...',
                              hintStyle: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 11,
                                color: AppColors.textSecondary,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                        if (_isSearchingAddress)
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6),
                            child: SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        else if (_searchController.text.isNotEmpty)
                          IconButton(
                            icon: const Icon(Icons.close, size: 16),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 28,
                              minHeight: 28,
                            ),
                            color: AppColors.textSecondary,
                            onPressed: _clearSearch,
                          ),
                      ],
                    ),
                  ),
                ),

                // Lista de Sugestões / Resultados da Busca
                if (_showSuggestions && _searchResults.isNotEmpty)
                  ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 320,
                      maxHeight: 180,
                    ),
                    child: Container(
                      margin: const EdgeInsets.only(top: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.borderGrey),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: ListView.separated(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: _searchResults.length,
                        separatorBuilder:
                            (_, __) => const Divider(
                              height: 1,
                              color: Color(0xFFEEEEEE),
                            ),
                        itemBuilder: (context, index) {
                          final item = _searchResults[index];
                          return InkWell(
                            onTap: () => _selectSearchResult(item),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 7,
                              ),
                              child: Row(
                                children: [
                                  _buildSearchItemIcon(item),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          item.title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontFamily: 'Inter',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        if (item.subtitle.isNotEmpty) ...[
                                          const SizedBox(height: 2),
                                          Text(
                                            item.subtitle,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontFamily: 'Inter',
                                              fontSize: 10,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
              ],
            ),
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
                if (_emergencyCoordinates != null) ...[
                  const SizedBox(height: 4),
                  _MapControlButton(
                    icon: Icons.emergency,
                    tooltip: 'Focar na emergência',
                    onPressed: () {
                      if (!_isMapReady || _emergencyCoordinates == null) return;
                      _mapController.move(_emergencyCoordinates!, _focusZoom);
                    },
                  ),
                ],
                if (markers.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  _MapControlButton(
                    icon: Icons.fit_screen_outlined,
                    tooltip: 'Enquadrar tudo no mapa',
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
          if (widget.resources.isNotEmpty &&
              markers.isEmpty &&
              _emergencyCoordinates == null)
            Positioned(
              left: 8,
              top: 50,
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

  Widget _buildSearchItemIcon(MapSearchResult item) {
    switch (item.type) {
      case MapSearchResultType.ambulance:
        final color = _statusColor(item.resource?.status ?? '');
        return Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.directions_car, size: 14, color: color),
        );

      case MapSearchResultType.emergency:
        final color = _gravityColor(item.emergency?.gravidade);
        return Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.medical_services, size: 14, color: color),
        );

      case MapSearchResultType.address:
        return Container(
          width: 26,
          height: 26,
          decoration: const BoxDecoration(
            color: Color(0xFFEFF6FF),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.location_on_outlined,
            size: 14,
            color: Color(0xFF2563EB),
          ),
        );
    }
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
