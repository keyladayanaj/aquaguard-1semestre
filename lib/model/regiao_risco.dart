import 'nivel_alerta.dart';

class RegiaoRisco {
  final String id;
  final String nome;
  final String cidade;
  final NivelAlerta nivel;
  final TipoRisco tipoRisco;
  final String descricao;
  final double latitude;
  final double longitude;

  const RegiaoRisco({
    required this.id,
    required this.nome,
    required this.cidade,
    required this.nivel,
    required this.tipoRisco,
    required this.descricao,
    required this.latitude,
    required this.longitude,
  });
}
