import 'package:flutter/material.dart';
import '../../navigation/app_routes.dart';

class _IntroPage {
  final IconData icone;
  final Color cor;
  final String titulo;
  final String descricao;

  const _IntroPage({
    required this.icone,
    required this.cor,
    required this.titulo,
    required this.descricao,
  });
}

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _pageController = PageController();
  int _paginaAtual = 0;

  final List<_IntroPage> _paginas = const [
    _IntroPage(
      icone: Icons.shield_outlined,
      cor: Color(0xFF1565C0),
      titulo: 'AquaGuard',
      descricao:
          'O AquaGuard é uma plataforma de prevenção e resposta a desastres hídricos que atua em duas frentes: antes do evento, alertando a população por meio de um modelo preditivo que gera mapas de risco com até 24 horas de antecedência.',
    ),
    _IntroPage(
      icone: Icons.radar,
      cor: Color(0xFF0288D1),
      titulo: 'Monitoramento em Tempo Real',
      descricao:
          'Acompanhe dados climáticos como temperatura, velocidade do vento, índice de chuva e umidade em tempo real. Nossas estações monitoram 24/7 para garantir sua segurança.',
    ),
    _IntroPage(
      icone: Icons.group,
      cor: Color(0xFF00897B),
      titulo: 'Apoio ao Resgate',
      descricao:
          'Durante e após o desastre, o AquaGuard apoia equipes de resgate com comunicação offline via rede mesh satelital e mapeamento em tempo real das áreas afetadas.',
    ),
    _IntroPage(
      icone: Icons.notifications_active,
      cor: Color(0xFFF57F17),
      titulo: 'Alertas Inteligentes',
      descricao:
          'Receba notificações antecipadas antes que o desastre aconteça. Nosso sistema preditivo analisa padrões climáticos e envia alertas para você e sua comunidade.',
    ),
  ];

  void _avancar() {
    if (_paginaAtual < _paginas.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  void _voltar() {
    if (_paginaAtual > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _sair() {
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isUltimaPagina = _paginaAtual == _paginas.length - 1;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Botão sair
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 8, right: 16),
                child: TextButton(
                  onPressed: _sair,
                  child: Text(
                    'Sair',
                    style: TextStyle(color: colors.onBackground.withOpacity(0.6)),
                  ),
                ),
              ),
            ),

            // PageView com as páginas
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _paginaAtual = index),
                itemCount: _paginas.length,
                itemBuilder: (context, index) {
                  final pagina = _paginas[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Ícone/imagem
                        Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: pagina.cor.withOpacity(0.1),
                            border: Border.all(
                              color: pagina.cor.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            pagina.icone,
                            size: 80,
                            color: pagina.cor,
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Título
                        Text(
                          pagina.titulo,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: colors.onBackground,
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Descrição
                        Text(
                          pagina.descricao,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.6,
                            color: colors.onBackground.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Indicadores de página
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _paginas.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: _paginaAtual == index ? 24 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: _paginaAtual == index
                        ? colors.primary
                        : colors.primary.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Botões avançar e voltar
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Row(
                children: [
                  // Botão voltar
                  if (_paginaAtual > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _voltar,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: BorderSide(color: colors.primary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Voltar'),
                      ),
                    ),
                  if (_paginaAtual > 0) const SizedBox(width: 12),
                  // Botão avançar / começar
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: _avancar,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        isUltimaPagina ? 'Começar' : 'Avançar',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
