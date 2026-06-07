import 'package:flutter/material.dart';

class AquaGuardLogo extends StatelessWidget {
  final double iconSize;
  final double fontSize;
  final bool showSubtitle;

  const AquaGuardLogo({
    super.key,
    this.iconSize = 64,
    this.fontSize = 32,
    this.showSubtitle = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconSize * 1.5,
          height: iconSize * 1.5,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                colors.primary,
                colors.secondary,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: colors.primary.withOpacity(0.4),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(Icons.shield, size: iconSize, color: Colors.white.withOpacity(0.3)),
              Icon(Icons.water_drop, size: iconSize * 0.6, color: Colors.white),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'AquaGuard',
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            color: colors.primary,
            letterSpacing: 1.2,
          ),
        ),
        if (showSubtitle) ...[
          const SizedBox(height: 4),
          Text(
            'Proteção Hídrica Inteligente',
            style: TextStyle(
              fontSize: 14,
              color: colors.onBackground.withOpacity(0.6),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ],
    );
  }
}
