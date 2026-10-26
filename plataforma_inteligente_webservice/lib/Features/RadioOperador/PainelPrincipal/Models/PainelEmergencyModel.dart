import 'package:latlong2/latlong.dart';

class PainelEmergencyModel {
  final String? id;
  final String numero;
  final String gravidade;
  final String apelido;
  final String municipio;
  final String bairro;
  final String recurso;
  final String recursoSolicitado;
  final String logradouro;
  final String numeroEndereco;
  final String pontoReferenciaLocal;
  final String avenidaProximaConhecida;
  final String pontoReferenciaAvenida;
  final String status;
  final String hospitalUpa;
  final bool hasCobrancaAlerta;
  final String latitude;
  final String longitude;

  String get nivelGravidade => switch (gravidade.trim().toUpperCase()) {
    'VERMELHO' => 'Vermelho',
    'AMARELO' => 'Amarelo',
    'VERDE' => 'Verde',
    'AZUL' => 'Azul',
    _ => 'Não informado',
  };

  LatLng? get coordinates {
    final rawLat = latitude.trim().replaceAll(',', '.');
    final rawLng = longitude.trim().replaceAll(',', '.');
    final lat = double.tryParse(rawLat);
    final lng = double.tryParse(rawLng);
    if (lat == null || lng == null) return null;
    if (lat == 0.0 && lng == 0.0) return null;
    if (lat < -90 || lat > 90 || lng < -180 || lng > 180) return null;
    return LatLng(lat, lng);
  }

  String get fullAddress {
    final parts = [
      logradouro,
      if (numeroEndereco.isNotEmpty &&
          numeroEndereco != 'S/N' &&
          numeroEndereco != 'Não informado')
        numeroEndereco,
      if (bairro.isNotEmpty && bairro != 'Não informado') bairro,
      if (municipio.isNotEmpty && municipio != 'Não informado') municipio,
    ].where((p) => p.isNotEmpty && p != 'Não informado').toList();
    return parts.join(', ');
  }

  String get idParaDetalhes {
    final identificador = id?.trim();
    return identificador == null || identificador.isEmpty
        ? numero
        : identificador;
  }

  const PainelEmergencyModel({
    this.id,
    required this.numero,
    required this.gravidade,
    required this.apelido,
    required this.municipio,
    required this.bairro,
    required this.recurso,
    this.recursoSolicitado = 'Não informado',
    this.logradouro = 'Não informado',
    this.numeroEndereco = 'Não informado',
    this.pontoReferenciaLocal = 'Não informado',
    this.avenidaProximaConhecida = 'Não informado',
    this.pontoReferenciaAvenida = 'Não informado',
    this.status = 'Aguardando empenho',
    this.hospitalUpa = 'Não informado',
    this.hasCobrancaAlerta = false,
    this.latitude = 'Não informado',
    this.longitude = 'Não informado',
  });

  PainelEmergencyModel copyWith({
    String? recurso,
    String? recursoSolicitado,
    String? logradouro,
    String? numeroEndereco,
    String? pontoReferenciaLocal,
    String? avenidaProximaConhecida,
    String? pontoReferenciaAvenida,
    String? status,
    String? hospitalUpa,
    bool? hasCobrancaAlerta,
    String? latitude,
    String? longitude,
  }) {
    return PainelEmergencyModel(
      id: id,
      numero: numero,
      gravidade: gravidade,
      apelido: apelido,
      municipio: municipio,
      bairro: bairro,
      recurso: recurso ?? this.recurso,
      recursoSolicitado: recursoSolicitado ?? this.recursoSolicitado,
      logradouro: logradouro ?? this.logradouro,
      numeroEndereco: numeroEndereco ?? this.numeroEndereco,
      pontoReferenciaLocal:
          pontoReferenciaLocal ?? this.pontoReferenciaLocal,
      avenidaProximaConhecida:
          avenidaProximaConhecida ?? this.avenidaProximaConhecida,
      pontoReferenciaAvenida:
          pontoReferenciaAvenida ?? this.pontoReferenciaAvenida,
      status: status ?? this.status,
      hospitalUpa: hospitalUpa ?? this.hospitalUpa,
      hasCobrancaAlerta:
          hasCobrancaAlerta ?? this.hasCobrancaAlerta,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
