import 'package:flutter/material.dart';

class AlertaScreen extends StatefulWidget {
  const AlertaScreen({super.key});

  @override
  State<AlertaScreen> createState() => _AlertaScreenState();
}

class _AlertaScreenState extends State<AlertaScreen> {
  final _notaController = TextEditingController();
  final _pontoReferenciaController = TextEditingController();

  String _tipoAlerta = 'Enchente';
  String _nivelUrgencia = 'Alto';
  bool _enviando = false;

  final List<String> _tiposAlerta = [
    'Enchente',
    'Deslizamento',
    'Alagamento',
    'Chuva Forte',
    'Outro',
  ];

  final List<String> _niveisUrgencia = ['Baixo', 'Médio', 'Alto', 'Crítico'];

  @override
  void dispose() {
    _notaController.dispose();
    _pontoReferenciaController.dispose();
    super.dispose();
  }

  Future<void> _enviarAlerta() async {
    if (_pontoReferenciaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Informe o ponto de referência!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _enviando = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _enviando = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ Alerta enviado com sucesso! Defesa Civil notificada.'),
        backgroundColor: Color(0xFF2E7D32),
        duration: Duration(seconds: 3),
      ),
    );

    Navigator.pop(context);
  }

  Color get _corUrgencia {
    switch (_nivelUrgencia) {
      case 'Baixo':
        return const Color(0xFF2E7D32);
      case 'Médio':
        return const Color(0xFFF57F17);
      case 'Alto':
        return const Color(0xFFE53935);
      case 'Crítico':
        return const Color(0xFFB71C1C);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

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
          'Enviar Alerta',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Banner de aviso
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFC62828).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFC62828).withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.warning_amber,
                              color: Color(0xFFC62828)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Use apenas em situações de risco real. Alertas falsos são crime.',
                              style: TextStyle(
                                fontSize: 12,
                                color: const Color(0xFFC62828).withOpacity(0.9),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Tipo de alerta
                    Text(
                      'Tipo de Ocorrência',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: colors.onBackground,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: colors.outline),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButton<String>(
                        value: _tipoAlerta,
                        isExpanded: true,
                        underline: const SizedBox(),
                        items: _tiposAlerta
                            .map((tipo) => DropdownMenuItem(
                                  value: tipo,
                                  child: Text(tipo),
                                ))
                            .toList(),
                        onChanged: (value) =>
                            setState(() => _tipoAlerta = value!),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Nível de urgência
                    Text(
                      'Nível de Urgência',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: colors.onBackground,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: _niveisUrgencia.map((nivel) {
                        final isSelected = _nivelUrgencia == nivel;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _nivelUrgencia = nivel),
                            child: Container(
                              margin: const EdgeInsets.only(right: 6),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? _corUrgencia
                                    : _corUrgencia.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: _corUrgencia.withOpacity(0.4),
                                ),
                              ),
                              child: Text(
                                nivel,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected
                                      ? Colors.white
                                      : _corUrgencia,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    // Ponto de referência
                    Text(
                      'Ponto de Referência *',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: colors.onBackground,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _pontoReferenciaController,
                      decoration: InputDecoration(
                        hintText: 'Ex: Próximo ao mercado na Rua das Flores',
                        prefixIcon: const Icon(Icons.location_pin),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Notas adicionais
                    Text(
                      'Notas / Observações',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: colors.onBackground,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _notaController,
                      maxLines: 4,
                      maxLength: 300,
                      decoration: InputDecoration(
                        hintText:
                            'Descreva a situação com detalhes: número de pessoas afetadas, se há feridos, acesso ao local...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Botões fixos no fundo
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _enviando ? null : _enviarAlerta,
                      icon: _enviando
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.send),
                      label: Text(
                        _enviando ? 'Enviando...' : 'Enviar Alerta',
                        style: const TextStyle(fontSize: 16),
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
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Voltar'),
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
