import 'package:flutter/material.dart';
import '../../model/dado_climatico.dart';

class DadoClimaticoCard extends StatelessWidget {
  final DadoClimatico dado;

  const DadoClimaticoCard({super.key, required this.dado});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.primary.withOpacity(0.2)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(dado.icone, color: colors.primary, size: 22),
          const SizedBox(height: 6),
          Text(
            '${dado.valor}${dado.unidade}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: colors.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            dado.titulo,
            style: TextStyle(
              fontSize: 10,
              color: colors.onSurface.withOpacity(0.6),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
