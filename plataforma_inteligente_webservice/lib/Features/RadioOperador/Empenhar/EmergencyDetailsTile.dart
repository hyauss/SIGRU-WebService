import 'package:flutter/material.dart';

import '../../../DesingSystem/Components/Color/AppColors.dart';
import '../../NovaEmergenciaTarm/Models/NovaEmergenciaModel.dart';
import '../PainelPrincipal/Models/PainelEmergencyModel.dart';
import 'EmpenharService.dart';

import '../../MedicoReguladorEmergencias/RegularEmergenciaMr/Components/DadosOcorrenciaMrSection.dart';
import '../../MedicoReguladorEmergencias/RegularEmergenciaMr/Components/DadosPacienteMrSection.dart';
import '../../MedicoReguladorEmergencias/RegularEmergenciaMr/Components/PerguntasEspecificasMrSection.dart';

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
    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent,
      ),
      child: ExpansionTile(
        onExpansionChanged: (isExpanded) {
          if (isExpanded) _loadDetails();
        },
        tilePadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        backgroundColor: Colors.white,
        collapsedBackgroundColor: Colors.white,
        iconColor: Colors.black,
        collapsedIconColor: Colors.black,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.borderGrey),
          borderRadius: BorderRadius.circular(6),
        ),
        collapsedShape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.borderGrey),
          borderRadius: BorderRadius.circular(6),
        ),
        title: const Text(
          'Detalhes da emergência',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        children: [
          const SizedBox(height: 20),
          _buildContent(),
        ],
      ),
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DadosOcorrenciaMrSection(
          occurrence: details,
        ),

        const SizedBox(height: 24),

        DadosPacienteMrSection(
          occurrence: details,
        ),

        const SizedBox(height: 24),

        PerguntasEspecificasMrSection(
          occurrence: details,
        ),
      ],
    );
  }
}