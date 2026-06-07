import 'package:flutter/material.dart';
import '../../navigation/app_routes.dart';
import '../components/aquaguard_logo.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();
  final _celularController = TextEditingController();
  final _cepController = TextEditingController();

  bool _senhaVisivel = false;
  bool _permiteLocalizacao = false;
  bool _carregando = false;

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _senhaController.dispose();
    _celularController.dispose();
    _cepController.dispose();
    super.dispose();
  }

  bool get _formularioValido =>
      _nomeController.text.isNotEmpty &&
      _emailController.text.isNotEmpty &&
      _senhaController.text.isNotEmpty;

  void _entrar() async {
    if (!_formularioValido) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha nome, e-mail e senha para continuar.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _carregando = true);
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() => _carregando = false);

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.dashboard,
      (route) => false,
      arguments: _nomeController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              // Logo centralizado
              Center(
                child: AquaGuardLogo(
                  iconSize: 40,
                  fontSize: 24,
                  showSubtitle: false,
                ),
              ),
              const SizedBox(height: 32),

              Text(
                'Bem-vindo!',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: colors.onBackground,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Crie sua conta para continuar',
                style: TextStyle(
                  fontSize: 14,
                  color: colors.onBackground.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 28),

              // Campo Nome
              TextField(
                controller: _nomeController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: 'Nome completo *',
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Campo E-mail
              TextField(
                controller: _emailController,
                onChanged: (_) => setState(() {}),
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'E-mail *',
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Campo Senha
              TextField(
                controller: _senhaController,
                onChanged: (_) => setState(() {}),
                obscureText: !_senhaVisivel,
                decoration: InputDecoration(
                  labelText: 'Senha *',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _senhaVisivel ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () =>
                        setState(() => _senhaVisivel = !_senhaVisivel),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Campo Celular/SMS
              TextField(
                controller: _celularController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Celular / SMS',
                  prefixIcon: const Icon(Icons.phone_outlined),
                  hintText: '(11) 99999-9999',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Campo CEP
              TextField(
                controller: _cepController,
                keyboardType: TextInputType.number,
                maxLength: 9,
                decoration: InputDecoration(
                  labelText: 'CEP',
                  prefixIcon: const Icon(Icons.location_on_outlined),
                  hintText: '00000-000',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // Switch de localização
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: colors.primary.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: colors.primary.withOpacity(0.15)),
                ),
                child: Row(
                  children: [
                    Icon(
                      _permiteLocalizacao
                          ? Icons.location_on
                          : Icons.location_off_outlined,
                      color: _permiteLocalizacao
                          ? colors.primary
                          : colors.onSurface.withOpacity(0.5),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Localização em tempo real',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: colors.onSurface,
                            ),
                          ),
                          Text(
                            'Permite alertas baseados na sua localização',
                            style: TextStyle(
                              fontSize: 11,
                              color: colors.onSurface.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _permiteLocalizacao,
                      onChanged: (value) =>
                          setState(() => _permiteLocalizacao = value),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Botão Entrar
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _carregando ? null : _entrar,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _carregando
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Entrar no App',
                          style: TextStyle(fontSize: 16),
                        ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  '* Campos obrigatórios',
                  style: TextStyle(
                    fontSize: 12,
                    color: colors.onBackground.withOpacity(0.4),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
