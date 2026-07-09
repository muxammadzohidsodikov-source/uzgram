import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../application/auth_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;
  bool _rememberMe = true;
  bool _obscure = true;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      await ref.read(authControllerProvider.notifier).signIn(
            identifier: _identifierController.text,
            password: _passwordController.text,
            rememberMe: _rememberMe,
          );

      if (!mounted) return;
      context.go('/');
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString().replaceFirst('Exception: ', '')),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final isWide = size.width >= 960;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isWide ? 1080 : (size.width > 500 ? 420 : double.infinity),
              ),
              child: isWide
                  ? Row(
                      children: [
                        Expanded(
                          child: _AuthIntroPanel(
                            title: 'UzGram',
                            subtitle:
                                'Oila va do‘stlaringiz bilan xavfsiz, qulay va zamonaviy tarzda ulaning.',
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _LoginFormCard(
                            formKey: _formKey,
                            identifierController: _identifierController,
                            passwordController: _passwordController,
                            loading: _loading,
                            rememberMe: _rememberMe,
                            obscure: _obscure,
                            onRememberChanged: (value) {
                              setState(() => _rememberMe = value);
                            },
                            onObscureToggle: () {
                              setState(() => _obscure = !_obscure);
                            },
                            onForgotPassword: () => context.push('/parolni-tiklash'),
                            onRegister: () => context.go('/royxatdan-otish'),
                            onSubmit: _onSubmit,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 24),
                        Text(
                          'UzGram',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Oila va do‘stlaringiz bilan xavfsiz ulaning',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 32),
                        _LoginFormCard(
                          formKey: _formKey,
                          identifierController: _identifierController,
                          passwordController: _passwordController,
                          loading: _loading,
                          rememberMe: _rememberMe,
                          obscure: _obscure,
                          onRememberChanged: (value) {
                            setState(() => _rememberMe = value);
                          },
                          onObscureToggle: () {
                            setState(() => _obscure = !_obscure);
                          },
                          onForgotPassword: () => context.push('/parolni-tiklash'),
                          onRegister: () => context.go('/royxatdan-otish'),
                          onSubmit: _onSubmit,
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LoginFormCard extends StatelessWidget {
  const _LoginFormCard({
    required this.formKey,
    required this.identifierController,
    required this.passwordController,
    required this.loading,
    required this.rememberMe,
    required this.obscure,
    required this.onRememberChanged,
    required this.onObscureToggle,
    required this.onForgotPassword,
    required this.onRegister,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController identifierController;
  final TextEditingController passwordController;
  final bool loading;
  final bool rememberMe;
  final bool obscure;
  final ValueChanged<bool> onRememberChanged;
  final VoidCallback onObscureToggle;
  final VoidCallback onForgotPassword;
  final VoidCallback onRegister;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Kirish',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: identifierController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Email yoki telefon',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Iltimos, email yoki telefon kiriting';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: passwordController,
                obscureText: obscure,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText: 'Parol',
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                    onPressed: onObscureToggle,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Iltimos, parolingizni kiriting';
                  }
                  if (value.length < 8) {
                    return 'Parol kamida 8 ta belgidan iborat bo‘lishi kerak';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Switch(
                    value: rememberMe,
                    onChanged: onRememberChanged,
                  ),
                  const SizedBox(width: 4),
                  const Expanded(
                    child: Text('Meni eslab qolish'),
                  ),
                  TextButton(
                    onPressed: loading ? null : onForgotPassword,
                    child: const Text('Parolni unutdingizmi?'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: loading ? null : onSubmit,
                child: loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation(Colors.white),
                        ),
                      )
                    : const Text('Kirish'),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Hisobingiz yo‘qmi?',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade700,
                    ),
                  ),
                  TextButton(
                    onPressed: loading ? null : onRegister,
                    child: const Text('Ro‘yxatdan o‘tish'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthIntroPanel extends StatelessWidget {
  const _AuthIntroPanel({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFE3F2FD),
            Color(0xFFF5F7FA),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              Icons.groups_rounded,
              color: theme.colorScheme.primary,
              size: 32,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: theme.textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            style: theme.textTheme.titleMedium?.copyWith(
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

