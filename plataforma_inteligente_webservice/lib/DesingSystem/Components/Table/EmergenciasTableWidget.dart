import 'package:flutter/material.dart';

import '../../Models/EmergenciaModel.dart';
import '../Badges/StatusBadge.dart';
import '../Color/AppColors.dart';

class EmergenciasTableWidget extends StatelessWidget {
  final List<EmergenciaModel> emergencias;

  const EmergenciasTableWidget({Key? key, required this.emergencias}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.borderGrey),
      ),
      child: DataTable(
        headingRowHeight: 40,
        dataRowMinHeight: 48,
        dataRowMaxHeight: 48,
        horizontalMargin: 16,
        columns: const [
          DataColumn(
            label: Text(
              'Número',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textSecondary),
            ),
          ),
          DataColumn(
            label: Text(
              'Apelido',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textSecondary),
            ),
          ),
          DataColumn(
            label: Text(
              'Tipo da ligação',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textSecondary),
            ),
          ),
          DataColumn(
            label: Text(
              'Status',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textSecondary),
            ),
          ),
        ],
        rows: emergencias.map((emergencia) {
          return DataRow(
            cells: [
              DataCell(
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, '/selected_emergency',arguments: emergencia.id);
                  },
                  child: Text(
                    emergencia.numero,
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
                    Navigator.pushNamed(context, '/selected_emergency',arguments: emergencia.id,);
                  },
                  child: Text(
                    emergencia.apelido,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
              DataCell(
                Text(
                  emergencia.tipoLigacao,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ),
              DataCell(
                StatusBadge(status: emergencia.status),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}