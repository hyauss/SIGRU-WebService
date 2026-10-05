import 'package:flutter/material.dart';
import '../Badges/StatusBadge.dart';
import '../Color/AppColors.dart';
import '../Buttons/MedicoReguladorActionButton.dart';
import '../../../Features/MedicoReguladorEmergencias/MedicoReguladorEmergenciaModel.dart';

class MedicoReguladorTableWidget extends StatelessWidget {
  final List<MedicoReguladorEmergenciaModel> emergencias;
  final Function(MedicoReguladorEmergenciaModel)? onActionTap;

  const MedicoReguladorTableWidget({
    Key? key,
    required this.emergencias,
    this.onActionTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.borderGrey),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: MediaQuery.of(context).size.width - 48,
          ),
          child: DataTable(
            headingRowHeight: 40,
            dataRowMinHeight: 52,
            dataRowMaxHeight: 52,
            horizontalMargin: 16,
            columnSpacing: 24,
            columns: const [
              DataColumn(
                label: Text(
                  'Número',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'Apelido',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'Tipo da ligação',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'Status',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'Ação',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
            rows: emergencias.map((e) {
              return DataRow(
                cells: [
                  DataCell(
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/selected_emergency',
                          arguments: e.id ?? e.numero,
                        );
                      },
                      child: Text(
                        e.numero,
                        style: const TextStyle(
                          fontSize: 12,
                          decoration: TextDecoration.underline,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primaryBlack,
                        ),
                      ),
                    ),
                  ),
                  DataCell(
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/selected_emergency',
                          arguments: e.id ?? e.numero,
                        );
                      },
                      child: Text(
                        e.apelido,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      e.tipoLigacao,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  DataCell(
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        StatusBadge(status: e.status),
                        if (e.hasCobrancaAlerta) ...[
                          const SizedBox(width: 10),
                          _buildCobrancaBadge(),
                        ],
                      ],
                    ),
                  ),
                  DataCell(
                    MedicoReguladorActionButton(
                      acaoTipo: e.acaoTipo,
                      onPressed: () {
                        if (onActionTap != null) {
                          onActionTap!(e);
                        }
                      },
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  // Componente "Cobrança feita" ajustado conforme a captura do Figma
  Widget _buildCobrancaBadge() {
    const Color cobrancaMaroon = Color(0xFF611C28);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Círculo com ponto de exclamação
        Container(
          width: 22,
          height: 22,
          decoration: const BoxDecoration(
            color: cobrancaMaroon,
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Text(
              '!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                height: 1.0,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        // Texto "Cobrança feita"
        const Text(
          'Cobrança\nfeita',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: cobrancaMaroon,
            height: 1.1,
          ),
        ),
      ],
    );
  }
}