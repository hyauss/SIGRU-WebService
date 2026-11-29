import 'package:flutter/material.dart';

class RadioFieldItem<T> {
  final T value;
  final String label;

  const RadioFieldItem({
    required this.value,
    required this.label,
  });
}

class RadioFieldComponent<T> extends StatelessWidget {
  final String label;
  final List<RadioFieldItem<T>> items;
  final T? value;
  final ValueChanged<T?>? onChanged;
  final Axis direction;
  final double bottomPadding;

  const RadioFieldComponent({
    super.key,
    required this.label,
    required this.items,
    required this.value,
    this.onChanged,
    this.direction = Axis.horizontal,
    this.bottomPadding = 24,
  });

  @override
  Widget build(BuildContext context) {
    final isHorizontal = direction == Axis.horizontal;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = 0; i < items.length; i++) ...[
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Radio<T>(
                      value: items[i].value,
                      groupValue: value,
                      onChanged: onChanged,
                      fillColor:
                          WidgetStateProperty.resolveWith<Color>((states) {
                        if (states.contains(WidgetState.selected)) {
                          return const Color(0xFF30AFF9);
                        }

                        return const Color(0xFF757575);
                      }),
                      overlayColor:
                          WidgetStateProperty.all(Colors.transparent),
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