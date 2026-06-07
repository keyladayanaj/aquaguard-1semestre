import 'package:flutter/material.dart';

class DadoClimatico {
  final String titulo;
  final String valor;
  final String unidade;
  final IconData icone;

  const DadoClimatico({
    required this.titulo,
    required this.valor,
    required this.unidade,
    required this.icone,
  });
}
