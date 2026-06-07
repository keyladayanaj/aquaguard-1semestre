import 'package:flutter/material.dart';

class RegiaoSegura {
  final String nome;
  final String tipo;
  final String endereco;
  final String distancia;
  final int capacidade;
  final IconData icone;

  const RegiaoSegura({
    required this.nome,
    required this.tipo,
    required this.endereco,
    required this.distancia,
    required this.capacidade,
    required this.icone,
  });
}
