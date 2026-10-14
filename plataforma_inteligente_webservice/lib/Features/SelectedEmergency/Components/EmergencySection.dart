import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/TitleComponent.dart';

class EmergencySection extends StatelessWidget {
    final String title;
    final List<Widget> children;
    final bool useWrap;
    final int columns;

    const EmergencySection({
        super.key,
        required this.title,
        required this.children,
        this.useWrap = true,
        this.columns = 4,
    });

    @override
    Widget build(BuildContext context) {
        if (children.isEmpty) {
            return const SizedBox.shrink();
        }

        return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                const SizedBox(height: 40),
                TitleComponent(title: title),
                const SizedBox(height: 16),

                if (!useWrap)
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: children,
                    )
                else
                    LayoutBuilder(
                        builder: (context, constraints) {
                            const spacing = 46.0;

                            final itemWidth =
                                (constraints.maxWidth - spacing * (columns - 1)) /
                                columns;

                            return Wrap(
                                spacing: spacing,
                                runSpacing: 20,
                                children: children.map((child) {
                                    return SizedBox(
                                        width: itemWidth,
                                        child: child,
                                    );
                                }).toList(),
                            );
                        },
                    ),
            ],
        );
    }
}