import 'package:flutter/material.dart';
import '../../model/regiao_risco.dart';
import '../../model/nivel_alerta.dart';
import '../../navigation/app_routes.dart';
import '../../repository/aquaguard_repository.dart';
import '../components/dado_climatico_card.dart';
import '../components/regiao_risco_card.dart';

class DashboardScreen extends StatefulWidget {
  final String nomeUsuario;

  const DashboardScreen({super.key, required this.nomeUsuario});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late List<RegiaoRisco> _regioesFiltradas;
  NivelAlerta? _filtroSelecionado;
  bool _atualizando = false;
  final String _ultimaAtualizacao = '04/06/2026 às 14:32';

  @override
  void initState() {
    super.initState();
    _regioesFiltradas = getAllRegioes();
  }

  void _aplicarFiltro(NivelAlerta? nivel) {
    setState(() {
      _filtroSelecionado = nivel;
      _regioesFiltradas = nivel == null
          ? getAllRegioes()
          : getRegioesByNivel(nivel);
    });
  }

  Future<void> _atualizar() async {
    setState(() => _atualizando = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() {
      _atualizando = false;
      _regioesFiltradas = _filtroSelecionado == null
          ? getAllRegioes()
          : getRegioesByNivel(_filtroSelecionado!);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Dados atualizados com sucesso!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _irParaAlerta() {
    Navigator.pushNamed(context, AppRoutes.alerta);
  }

  void _irParaRegiaoSegura(RegiaoRisco regiao) {
    Navigator.pushNamed(
      context,
      AppRoutes.regiaoSegura,
      arguments: regiao,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final dadosClimaticos = getDadosClimaticos();

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'AquaGuard',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: colors.primary,
              ),
            ),
            Text(
              'Olá, ${widget.nomeUsuario}',
              style: TextStyle(
                fontSize: 12,
                color: colors.onBackground.withOpacity(0.6),
              ),
            ),
          ],
        ),
        actions: [
          // Botão atualizar
          IconButton(
            onPressed: _atualizando ? null : _atualizar,
            tooltip: 'Atualizar',
            icon: _atualizando
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: colors.primary,
                    ),
                  )
                : const Icon(Icons.refresh),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Botão Enviar Alerta ──────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _irParaAlerta,
                icon: const Icon(Icons.campaign_outlined),
                label: const Text(
                  'Enviar Alerta de Emergência',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFC62828),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),

          // ── Lista Horizontal de Dados Climáticos ─────────────────────────
          Padding(
            padding: const EdgeInsets.only(top: 16, left: 16, bottom: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Condições Climáticas',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: colors.onBackground,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 90,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: dadosClimaticos.length,
              itemBuilder: (context, index) {
                return DadoClimaticoCard(dado: dadosClimaticos[index]);
              },
            ),
          ),

          // ── Filtros por Nível ────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Regiões de Risco',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: colors.onBackground,
                    ),
                  ),
                ),
                Text(
                  _ultimaAtualizacao,
                  style: TextStyle(
                    fontSize: 10,
                    color: colors.onBackground.withOpacity(0.4),
                  ),
                ),
              ],
            ),
          ),

          // Chips de filtro
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildFilterChip('Todos', null, colors),
                const SizedBox(width: 8),
                _buildFilterChip('OK', NivelAlerta.ok, colors),
                const SizedBox(width: 8),
                _buildFilterChip('Atenção', NivelAlerta.atencao, colors),
                const SizedBox(width: 8),
                _buildFilterChip('Crítico', NivelAlerta.critico, colors),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // ── Lista Vertical de Regiões ─────────────────────────────────────
          Expanded(
            child: _regioesFiltradas.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_circle_outline,
                            size: 56, color: colors.primary.withOpacity(0.4)),
                        const SizedBox(height: 12),
                        Text(
                          'Nenhuma região encontrada\npara este filtro.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: colors.onBackground.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _regioesFiltradas.length,
                    itemBuilder: (context, index) {
                      final regiao = _regioesFiltradas[index];
                      return RegiaoRiscoCard(
                        regiao: regiao,
                        onTap: () => _irParaRegiaoSegura(regiao),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, NivelAlerta? nivel, ColorScheme colors) {
    final isSelected = _filtroSelecionado == nivel;
    final cor = nivel?.cor ?? colors.primary;

    return GestureDetector(
      onTap: () => _aplicarFiltro(nivel),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? cor : cor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: cor.withOpacity(0.4)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : cor,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
