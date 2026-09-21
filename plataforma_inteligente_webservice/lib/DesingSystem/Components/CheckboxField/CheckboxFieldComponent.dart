import 'package:flutter/material.dart';

class CheckboxFieldItem {
  final String label;

  const CheckboxFieldItem({
    required this.label,
  });
}

class CheckboxFieldComponent extends StatelessWidget {
  final String label;
  final List<CheckboxFieldItem> items;
  final List<bool> values;
  final Axis direction;
  final ValueChanged<int>? onChanged;

  const CheckboxFieldComponent({
    super.key,
    required this.label,
    required this.items,
    required this.values,
    this.direction = Axis.horizontal,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isHorizontal = direction == Axis.horizontal;

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          Flex(
            direction: direction,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (int i = 0; i < items.length; i++) ...[
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      value: values[i],
                      onChanged: (_) {
                        onChanged?.call(i);
                      },
                      activeColor: Colors.black,
                      checkColor: Colors.white,
                      materialTapTargetSize:
                          MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),

                    Text(
                      items[i].label,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),

                if (i < items.length - 1)
                  SizedBox(
                    width: isHorizontal ? 32 : 0,
                    height: isHorizontal ? 0 : 16,
                  ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}