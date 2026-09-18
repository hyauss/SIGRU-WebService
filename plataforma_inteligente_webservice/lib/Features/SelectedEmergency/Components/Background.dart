import 'package:flutter/material.dart';

   class BackgroundPill extends StatelessWidget {
      final Widget? child;
      final EdgeInsetsGeometry? padding;
    
      const BackgroundPill({
        super.key,
        this.child,
        this.padding,
      });
    
      @override
      Widget build(BuildContext context) {
        return Container(
          padding: padding ?? const EdgeInsets.all(24.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: child,
        );
      }
    }

