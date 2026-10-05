import 'package:flutter/material.dart';

enum TipoAcaoMR {
  regular,        // Botão Preto: Regular >
  riscoRelatado,  // Botão Vermelho: Risco relatado >
  definirConduta, // Botão Azul: Definir conduta >
  finalizar,      // Botão Verde: Finalizar ✓
}

class MedicoReguladorEmergenciaModel {
  final String numero;
  final String apelido;
  final String tipoLigacao;
  final String status;
  final bool hasCobrancaAlerta;
  final TipoAcaoMR acaoTipo;

  MedicoReguladorEmergenciaModel({
    required this.numero,
    required this.apelido,
    required this.tipoLigacao,
    required this.status,
    this.hasCobrancaAlerta = false,
    required this.acaoTipo,
  });
}