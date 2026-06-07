import 'package:flutter/material.dart';

enum NivelAlerta {
  ok(titulo: 'OK', cor: Color(0xFF2E7D32), icone: Icons.check_circle),
  atencao(titulo: 'Atenção', cor: Color(0xFFF57F17), icone: Icons.warning_amber),
  critico(titulo: 'Crítico', cor: Color(0xFFC62828), icone: Icons.dangerous);

  final String titulo;
  final Color cor;
  final IconData icone;

  const NivelAlerta({
    required this.titulo,
    required this.cor,
    required this.icone,
  });
}

enum TipoRisco {
  deslizamento(titulo: 'Deslizamento', icone: Icons.landslide),
  chuvaForte(titulo: 'Chuva Forte', icone: Icons.thunderstorm),
  alagamento(titulo: 'Alagamento', icone: Icons.water),
  enchente(titulo: 'Enchente', icone: Icons.flood);

  final String titulo;
  final IconData icone;

  const TipoRisco({required this.titulo, required this.icone});
}
