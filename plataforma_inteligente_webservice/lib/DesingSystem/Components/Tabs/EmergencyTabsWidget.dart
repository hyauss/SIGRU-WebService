import 'package:flutter/material.dart';
import '../Color/AppColors.dart';

enum EmergencyTab { ativas, historico }

class EmergencyTabsWidget extends StatelessWidget {
  final EmergencyTab activeTab;
  final ValueChanged<EmergencyTab> onTabChanged;

  const EmergencyTabsWidget({
    Key? key,
    required this.activeTab,
    required this.onTabChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isAtivas = activeTab == EmergencyTab.ativas;

    return Row(
      children: [
        // Aba "Emergências ativas"
        isAtivas
            ? _buildActivePill('Emergências ativas')
            : _buildInactiveTab(
                label: 'Emergências ativas',
                onTap: () => onTabChanged(EmergencyTab.ativas),
              ),
        const SizedBox(width: 8),

        // Aba "Histórico de emergências"
        !isAtivas
            ? _buildActivePill('Histórico de emergências')
            : _buildInactiveTab(
                label: 'Histórico de emergências',
                onTap: () => onTabChanged(EmergencyTab.historico),
              ),
      ],
    );
  }

  Widget _buildActivePill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.activeTabBackground,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: AppColors.primaryBlack,
        ),
      ),
    );
  }

  Widget _buildInactiveTab({required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}