import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import '../../../Features/RadioOperador/PainelPrincipal/Models/PainelEmergencyModel.dart';
import '../../../Features/RadioOperador/PainelPrincipal/Models/PainelResourceModel.dart';
import 'MapPlaceholder.dart';

enum MapSearchResultType {
  ambulance,
  emergency,
  address,
}

class MapSearchResult {
  final MapSearchResultType type;
  final String title;
  final String subtitle;
  final LatLng? coordinates;
  final PainelResourceModel? resource;
  final PainelEmergencyModel? emergency;

  const MapSearchResult({
    required this.type,
    required this.title,
    required this.subtitle,
    this.coordinates,
    this.resource,
    this.emergency,
  });
}

class MapSearchService {
  static List<MapSearchResult> searchLocal({
    required String query,
    required List<PainelResourceModel> resources,
    required List<PainelEmergencyModel> emergencies,
  }) {
    final cleanQuery = query.trim().toLowerCase();
    if (cleanQuery.isEmpty) return const [];

    final results = <MapSearchResult>[];

    // 1. Busca em Ambulâncias
    for (final resource in resources) {
      final matchName = resource.nome.toLowerCase().contains(cleanQuery);
      final matchPlate = resource.placa.toLowerCase().contains(cleanQuery);
      final matchStatus = resource.status.toLowerCase().contains(cleanQuery);
      final matchType = resource.tipo.toLowerCase().contains(cleanQuery);
      final matchLoc = resource.localizacao.toLowerCase().contains(cleanQuery);

      if (matchName || matchPlate || matchStatus || matchType || matchLoc) {
        final coords = MapPlaceholder.parseCoordinates(resource);
        results.add(
          MapSearchResult(
            type: MapSearchResultType.ambulance,
            title: resource.nome,
            subtitle: '${resource.status} • ${resource.tipo}',
            coordinates: coords,
            resource: resource,
          ),
        );
      }
    }

    // 2. Busca em Emergências
    for (final emergency in emergencies) {
      final matchNum = emergency.numero.toLowerCase().contains(cleanQuery);
      final matchApelido = emergency.apelido.toLowerCase().contains(cleanQuery);
      final matchBairro = emergency.bairro.toLowerCase().contains(cleanQuery);
      final matchCity = emergency.municipio.toLowerCase().contains(cleanQuery);
      final matchStreet = emergency.logradouro.toLowerCase().contains(cleanQuery);
      final matchRecurso = emergency.recurso.toLowerCase().contains(cleanQuery);

      if (matchNum || matchApelido || matchBairro || matchCity || matchStreet || matchRecurso) {
        // Tenta achar coordenadas da emergência (diretas ou da ambulância associada)
        LatLng? coords = emergency.coordinates;
        if (coords == null) {
          for (final r in resources) {
            if (r.nome == emergency.recurso || r.placa == emergency.recurso) {
              coords = MapPlaceholder.parseCoordinates(r);
              break;
            }
          }
        }

        final endereco = [
          emergency.logradouro,
          if (emergency.numeroEndereco.isNotEmpty && emergency.numeroEndereco != 'S/N')
            emergency.numeroEndereco,
          if (emergency.bairro.isNotEmpty && emergency.bairro != 'Não informado')
            emergency.bairro,
          if (emergency.municipio.isNotEmpty && emergency.municipio != 'Não informado')
            emergency.municipio,
        ].where((e) => e != 'Não informado').join(', ');

        results.add(
          MapSearchResult(
            type: MapSearchResultType.emergency,
            title: 'Emergência #${emergency.numero} • ${emergency.apelido}',
            subtitle: endereco.isNotEmpty ? endereco : 'Status: ${emergency.status}',
            coordinates: coords,
            emergency: emergency,
          ),
        );
      }
    }

    return results;
  }

  static Future<List<MapSearchResult>> searchAddress(String query) async {
    final cleanQuery = query.trim();
    if (cleanQuery.length < 3) return const [];

    try {
      final uri = Uri.parse(
        'https://photon.komoot.io/api/?q=${Uri.encodeComponent(cleanQuery)}&limit=5',
      );

      final response = await http
          .get(
            uri,
            headers: {'User-Agent': 'plataforma_inteligente_webservice/1.0'},
          )
          .timeout(const Duration(seconds: 4));

      if (response.statusCode != 200) return const [];

      final data = jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      final features = data['features'] as List<dynamic>? ?? [];

      final results = <MapSearchResult>[];
      for (final item in features) {
        if (item is! Map<String, dynamic>) continue;
        final geom = item['geometry'] as Map<String, dynamic>?;
        final props = item['properties'] as Map<String, dynamic>?;
        if (geom == null || props == null) continue;

        final coords = geom['coordinates'] as List<dynamic>?;
        if (coords == null || coords.length < 2) continue;

        final lng = (coords[0] as num).toDouble();
        final lat = (coords[1] as num).toDouble();

        final name = (props['name'] ?? props['street'] ?? 'Local').toString();
        final city = (props['city'] ?? props['district'] ?? '').toString();
        final state = (props['state'] ?? '').toString();

        final subtitleParts = [
          if (city.isNotEmpty) city,
          if (state.isNotEmpty) state,
          if (props['country'] != null) props['country'].toString(),
        ];

        results.add(
          MapSearchResult(
            type: MapSearchResultType.address,
            title: name,
            subtitle: subtitleParts.join(' - '),
            coordinates: LatLng(lat, lng),
          ),
        );
      }

      return results;
    } catch (_) {
      return const [];
    }
  }
}
