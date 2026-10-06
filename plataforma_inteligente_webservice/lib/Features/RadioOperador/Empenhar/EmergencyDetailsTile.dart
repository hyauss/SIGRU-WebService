import 'package:flutter/material.dart';

import '../../../DesingSystem/Components/Color/AppColors.dart';
import '../../NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import '../PainelPrincipal/Models/PainelEmergencyModel.dart';
import 'EmpenharService.dart';

class EmergencyDetailsTile extends StatefulWidget {
  final PainelEmergencyModel emergency;

  const EmergencyDetailsTile({super.key, required this.emergency});

  @override
  State<EmergencyDetailsTile> createState() => _EmergencyDetailsTileState();
}

class _EmergencyDetailsTileState extends State<EmergencyDetailsTile> {
  final EmpenharService _service = EmpenharService();
  NovaEmergenciaModel? _emergencyDetails;
  bool _isLoading = false;
  bool _detailsRequested = false;
  String? _error;

  Future<void> _loadDetails() async {
    if (_detailsRequested) return;

    setState(() {
      _detailsRequested = true;
      _isLoading = true;
      _error = null;
    });

    try {
      final details = await _service.getEmergencyDetails(widget.emergency);
      if (!mounted) return;
      setState(() => _emergencyDetails = details);
    } catch (exception) {
      if (!mounted) return;
      setState(() {
        _error = 'Não foi possível carregar os detalhes: $exception';
        _detailsRequested = false;
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      onExpansionChanged: (isExpanded) {
        if (isExpanded) _loadDetails();
      },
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
      children: [_buildContent()],
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_error != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_error!, style: const TextStyle(fontSize: 12)),
            TextButton(
              onPressed: _loadDetails,
              child: const Text('Tentar novamente'),
            ),
          ],
        ),
      );
    }

    final details = _emergencyDetails;
    if (details == null) return const SizedBox.shrink();

    final registeredAt = details.registradaEm;
    final formattedRegisteredAt =
        registeredAt == null
            ? null
            : '${registeredAt.day.toString().padLeft(2, '0')}/'
                '${registeredAt.month.toString().padLeft(2, '0')}/'
                '${registeredAt.year} às '
                '${registeredAt.hour.toString().padLeft(2, '0')}:'
                '${registeredAt.minute.toString().padLeft(2, '0')}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _EmergencyDetailsSection(
          title: 'Resumo',
          fields: [
            _EmergencyDetailsField('Apelido', details.apelido?.label ?? '-'),
            _EmergencyDetailsField('Tipo da ligação', details.tipoLigacao.label),
            _EmergencyDetailsField('Registrada em', formattedRegisteredAt),
            _EmergencyDetailsField(
              'Gravidade',
              details.gravidadeCalculada ?? details.gravidade,
            ),
          ],
        ),
        _EmergencyDetailsSection(
          title: 'Dados da ocorrência',
          fields: [
            _EmergencyDetailsField('Nome do solicitante', details.nomeSolicitante),
            _EmergencyDetailsField(
              'Telefone do solicitante',
              details.telefoneSolicitante,
            ),
            _EmergencyDetailsField('Município', details.municipio),
            _EmergencyDetailsField('Logradouro', details.logradouro),
            _EmergencyDetailsField('Número', details.numeroEndereco),
            _EmergencyDetailsField(
              'Avenida próxima conhecida',
              details.avenidaProximaConhecida,
            ),
            _EmergencyDetailsField(
              'Ponto de referência do local',
              details.pontoReferenciaLocal,
            ),
            _EmergencyDetailsField('Bairro', details.bairro),
            _EmergencyDetailsField(
              'Descrição da ocorrência',
              details.descricaoOcorrencia,
            ),
          ],
        ),
        _EmergencyDetailsSection(
          title: 'Dados do paciente',
          fields: [
            _EmergencyDetailsField(
              'Como está a fala do paciente?',
              details.falaDoPaciente,
            ),
            _EmergencyDetailsField('Mexe os braços?', details.mexeOsBracos),
            _EmergencyDetailsField(
              'Pele quente ou fria?',
              details.peleQuenteOuFria,
            ),
            _EmergencyDetailsField('Está sangrando?', details.estaSangrando),
          ],
        ),
        if (details.perguntasEspecificas?.toMap().isNotEmpty ?? false)
          _EmergencyDetailsSection(
            title: 'Perguntas específicas',
            fields: [
              for (final question
                  in details.perguntasEspecificas!.toMap().entries)
                _EmergencyDetailsField(
                  question.key,
                  question.value.toString(),
                ),
            ],
          ),
      ],
    );
  }
}

class _EmergencyDetailsSection extends StatelessWidget {
  final String title;
  final List<_EmergencyDetailsField> fields;

  const _EmergencyDetailsSection({required this.title, required this.fields});

  @override
  Widget build(BuildContext context) {
    final visibleFields =
        fields.where((field) => field.value?.trim().isNotEmpty ?? false).toList();
    if (visibleFields.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns =
                  constraints.maxWidth >= 900
                      ? 4
                      : constraints.maxWidth >= 500
                      ? 2
                      : 1;
              const spacing = 18.0;
              final itemWidth =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;
              return Wrap(
                spacing: spacing,
                runSpacing: 14,
                children: [
                  for (final field in visibleFields)
                    SizedBox(width: itemWidth, child: field),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _EmergencyDetailsField extends StatelessWidget {
  final String title;
  final String? value;

  const _EmergencyDetailsField(this.title, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(value!, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}
