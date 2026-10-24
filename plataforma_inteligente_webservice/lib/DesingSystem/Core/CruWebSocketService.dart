
import 'dart:convert';

import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/SecureStorage.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Core/ApiConfig.dart';
import 'package:flutter/foundation.dart';

class CruWebSocketService {
  WebSocketChannel? _channel;

  Future<void> conectar({
    required void Function(Map<String, dynamic>) onDesistencia,
    void Function(Map<String, dynamic>)? onTriagemConcluida,
    void Function(Map<String, dynamic>)? onRiscoRelatado,
    void Function(Map<String, dynamic>)? onAguardandoLiberacaoRo,
    void Function(Map<String, dynamic>)? onAtualizarPainelRo,
    void Function(Map<String, dynamic>)? onAbandonoCena,
    void Function(Map<String, dynamic>)? onAtualizarEmergenciasMr,
    void Function(Map<String, dynamic>)? onAguardandoFinalizacaoMr,
    void Function(Map<String, dynamic>)? onEmergenciaFinalizada,
    void Function(Map<String, dynamic>)? onAtualizarEmergenciasTarm,
  }) async {
    final token = await SecureStorage.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Token não encontrado');
    }

    final apiUri = Uri.parse(ApiConfig.baseUrl);

    final wsUri = apiUri.replace(
      scheme: apiUri.scheme == 'https' ? 'wss' : 'ws',
      path: '/ws/cru',
      queryParameters: {'token': token},
    );

    final channel = WebSocketChannel.connect(wsUri);
    _channel = channel;

    debugPrint(
      '[WS CRU] Tentando conectar: ${wsUri.replace(query: '')}',
    );

    await channel.ready;

    debugPrint('[WS CRU] Conectado com sucesso!');

    channel.stream.listen(
      (mensagem) {
        debugPrint('[WS CRU] Mensagem recebida: $mensagem');

        try {
          final dados = jsonDecode(mensagem as String);

          if (dados is! Map<String, dynamic>) return;

          switch (dados['tipo']) {
            case 'DESISTENCIA':
              onDesistencia(dados);
              break;

            case 'TRIAGEM_CONCLUIDA':
              onTriagemConcluida?.call(dados);
              break;

            case 'RISCO_RELATADO':
              onRiscoRelatado?.call(dados);
              break;

            case 'AGUARDANDO_LIBERACAO_RO':
              onAguardandoLiberacaoRo?.call(dados);
              break;

            case 'ATUALIZAR_PAINEL_RO':
              onAtualizarPainelRo?.call(dados);
              break;

            case 'ABANDONO_CENA':
              onAbandonoCena?.call(dados);
              break;
            case 'ATUALIZAR_EMERGENCIAS_MR':
              onAtualizarEmergenciasMr?.call(dados);
              break;
            case 'AGUARDANDO_FINALIZACAO_MR':
              onAguardandoFinalizacaoMr?.call(dados);
              break;
            case 'EMERGENCIA_FINALIZADA':
              onEmergenciaFinalizada?.call(dados);
              break;
            case 'ATUALIZAR_EMERGENCIAS_TARM':
              debugPrint(
                '[WS CRU] Atualização solicitada para o TARM: '
                '${dados['ocorrenciaId']}',
              );

              onAtualizarEmergenciasTarm?.call(dados);
              break;
          }
        } catch (e) {
          debugPrint(
            '[WS CRU] Erro ao processar mensagem: $e',
          );
        }
      },
      onError: (erro) {
        debugPrint('[WS CRU] Erro: $erro');
      },
      onDone: () {
        debugPrint('[WS CRU] Conexão encerrada');
      },
    );
  }

  Future<void> desconectar() async {
    await _channel?.sink.close();
    _channel = null;
  }
}
