import 'package:flutter/material.dart';
import '../../model/regiao_risco.dart';
import '../../repository/aquaguard_repository.dart';
import '../components/regiao_segura_card.dart';

class RegiaoSeguraScreen extends StatelessWidget {
  final RegiaoRisco? regiao;

  const RegiaoSeguraScreen({super.key, this.regiao});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final regioesSeguras = getRegioesSeguras();
    final nivelCor = regiao?.nivel.cor ?? colors.primary;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Regiões Seguras',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Card da região em risco
              if (regiao != null) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: nivelCor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: nivelCor.withOpacity(0.4)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(regiao!.nivel.icone, color: nivelCor),
                          const SizedBox(width: 8),
                          Text(
                            'Região em Alerta: ${regiao!.nivel.titulo}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: nivelCor,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        regiao!.nome,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: colors.onSurface,
                        ),
                      ),
                      Text(
                        regiao!.cidade,
                        style: TextStyle(
                          fontSize: 13,
                          color: colors.onSurface.withOpacity(0.6),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        regiao!.descricao,
                        style: TextStyle(
                          fontSize: 13,
                          color: colors.onSurface.withOpacity(0.8),
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Recomendações
              Text(
                'Recomendações',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: colors.onBackground,
                ),
              ),
              const SizedBox(height: 12),
              _buildRecomendacao(
                context,
                Icons.run_circle_outlined,
                'Evacue imediatamente',
                'Não espere a situação piorar. Leve documentos, medicamentos e itens essenciais.',
                const Color(0xFFC62828),
              ),
              _buildRecomendacao(
                context,
                Icons.phone_in_talk,
                'Ligue 193 (Bombeiros)',
                'Em caso de emergência, contate os bombeiros ou a Defesa Civil pelo 199.',
                const Color(0xFF1565C0),
              ),
              _buildRecomendacao(
                context,
                Icons.water_drop_outlined,
                'Evite água de enchente',
                'A água pode estar contaminada. Não entre em contato e não consuma.',
                const Color(0xFF0288D1),
              ),
              _buildRecomendacao(
                context,
                Icons.family_restroom,
                'Avise familiares',
                'Comunique sua localização e destino para familiares e amigos.',
                const Color(0xFF00897B),
              ),

              const SizedBox(height: 24),

              // Locais seguros próximos
              Row(
                children: [
                  Text(
                    'Abrigos e Apoio Próximos',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: colors.onBackground,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${regioesSeguras.length} locais',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: regioesSeguras.length,
                itemBuilder: (context, index) {
                  return RegiaoSeguraCard(regiaoSegura: regioesSeguras[index]);
                },
              ),

              const SizedBox(height: 16),

              // Botão voltar
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Voltar ao Dashboard'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecomendacao(
    BuildContext context,
    IconData icone,
    String titulo,
    String descricao,
    Color cor,
  ) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cor.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: cor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icone, color: cor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  descricao,
                  style: TextStyle(
                    fontSize: 12,
                    color: colors.onSurface.withOpacity(0.6),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
