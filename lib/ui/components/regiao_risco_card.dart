import 'package:flutter/material.dart';
import '../../model/regiao_risco.dart';

class RegiaoRiscoCard extends StatelessWidget {
  final RegiaoRisco regiao;
  final VoidCallback onTap;

  const RegiaoRiscoCard({
    super.key,
    required this.regiao,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final nivelCor = regiao.nivel.cor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: nivelCor.withOpacity(0.4), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: nivelCor.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              // Indicador de nível (bolinha colorida)
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: nivelCor.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(regiao.nivel.icone, color: nivelCor, size: 24),
              ),
              const SizedBox(width: 12),
              // Info da região
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      regiao.nome,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      regiao.cidade,
                      style: TextStyle(
                        fontSize: 12,
                        color: colors.onSurface.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        // Badge nível
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: nivelCor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            regiao.nivel.titulo,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        // Badge tipo risco
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: colors.primary.withOpacity(0.3),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                regiao.tipoRisco.icone,
                                size: 10,
                                color: colors.primary,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                regiao.tipoRisco.titulo,
                                style: TextStyle(
                                  color: colors.primary,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: colors.onSurface.withOpacity(0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
