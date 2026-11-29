import 'package:flutter/material.dart';

import '../../Models/HistoricoEmergenciaModel.dart';
import '../Badges/MotivoBadge.dart';
import '../Color/AppColors.dart';

class HistoricoTableWidget extends StatelessWidget {
  final List<HistoricoEmergenciaModel> historico;

  const HistoricoTableWidget({Key? key, required this.historico}) : super(key: key);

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
              'Encerrado em',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textSecondary),
            ),
          ),
          DataColumn(
            label: Text(
              'Motivo',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textSecondary),
            ),
          ),
        ],
        rows: historico.map((item) {
          return DataRow(
            cells: [
              DataCell(
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, '/selected_emergency',arguments: item.id);
                  },
                  child: Text(
                    item.numero,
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
                Text(
                  item.apelido,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              DataCell(
                Text(
                  item.tipoLigacao,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ),
              DataCell(
                Text(
                  item.encerradoEm,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ),
              DataCell(
                MotivoBadge(motivo: item.motivo),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}