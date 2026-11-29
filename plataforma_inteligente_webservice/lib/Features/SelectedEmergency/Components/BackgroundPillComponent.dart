import 'package:flutter/material.dart';

   class BackgroundPillComponent extends StatelessWidget {
      final Widget? child;
      final EdgeInsetsGeometry? padding;
    
      const BackgroundPillComponent({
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

