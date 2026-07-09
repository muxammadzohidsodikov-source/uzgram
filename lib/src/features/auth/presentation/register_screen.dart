import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../application/auth_controller.dart';
import '../data/auth_repository.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _birthDateController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String? _gender;
  bool _termsAccepted = false;
  bool _loading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _birthDateController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final initial = DateTime(now.year - 18, now.month, now.day);

    final result = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1950),
      lastDate: DateTime(now.year - 13, now.month, now.day),
      helpText: 'Tug‘ilgan sanani tanlang',
      cancelText: 'Bekor qilish',
      confirmText: 'Tanlash',
    );

    if (result != null) {
      _birthDateController.text =
          '${result.day.toString().padLeft(2, '0')}.${result.month.toString().padLeft(2, '0')}.${result.year}';
      setState(() {});
    }
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Parolni kiriting';
    }
    if (value.length < 8) {
      return 'Parol kamida 8 ta belgidan iborat bo‘lishi kerak';
    }
    final hasUpper = value.contains(RegExp(r'[A-Z]'));
    final hasLower = value.contains(RegExp(r'[a-z]'));
    final hasDigit = value.contains(RegExp(r'[0-9]'));
    if (!hasUpper || !hasLower || !hasDigit) {
      return 'Parol kamida 1 ta katta harf, 1 ta kichik harf va 1 ta raqamdan iborat bo‘lishi kerak';
    }
    return null;
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_termsAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Davom etish uchun foydalanish shartlariga rozilik bildiring'),
        ),
      );
      return;
    }

    setState(() => _loading = true);

    try {
      final parts = _birthDateController.text.split('.');
      final birthDate = DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );

      await ref.read(authControllerProvider.notifier).register(
            RegisterRequest(
              firstName: _firstNameController.text,
              lastName: _lastNameController.text,
              username: _usernameController.text,
              phone: _phoneController.text,
              email: _emailController.text,
              birthDate: birthDate,
              password: _passwordController.text,
              gender: _gender,
            ),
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
    final isWide = size.width >= 1100;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ro‘yxatdan o‘tish'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isWide ? 1180 : (size.width > 500 ? 560 : double.infinity),
              ),
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _RegisterIntroPanel(theme: theme),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          flex: 2,
                          child: _RegisterFormCard(
                            formKey: _formKey,
                            firstNameController: _firstNameController,
                            lastNameController: _lastNameController,
                            usernameController: _usernameController,
                            phoneController: _phoneController,
                            emailController: _emailController,
                            birthDateController: _birthDateController,
                            passwordController: _passwordController,
                            confirmPasswordController: _confirmPasswordController,
                            gender: _gender,
                            termsAccepted: _termsAccepted,
                            loading: _loading,
                            obscurePassword: _obscurePassword,
                            obscureConfirmPassword: _obscureConfirmPassword,
                            onPickBirthDate: _pickBirthDate,
                            onPasswordValidation: _validatePassword,
                            onGenderChanged: (value) {
                              setState(() => _gender = value);
                            },
                            onTermsChanged: (value) {
                              setState(() => _termsAccepted = value ?? false);
                            },
                            onTogglePassword: () {
                              setState(() => _obscurePassword = !_obscurePassword);
                            },
                            onToggleConfirmPassword: () {
                              setState(() {
                                _obscureConfirmPassword =
                                    !_obscureConfirmPassword;
                              });
                            },
                            onSubmit: _onSubmit,
                          ),
                        ),
                      ],
                    )
                  : _RegisterFormCard(
                      formKey: _formKey,
                      firstNameController: _firstNameController,
                      lastNameController: _lastNameController,
                      usernameController: _usernameController,
                      phoneController: _phoneController,
                      emailController: _emailController,
                      birthDateController: _birthDateController,
                      passwordController: _passwordController,
                      confirmPasswordController: _confirmPasswordController,
                      gender: _gender,
                      termsAccepted: _termsAccepted,
                      loading: _loading,
                      obscurePassword: _obscurePassword,
                      obscureConfirmPassword: _obscureConfirmPassword,
                      onPickBirthDate: _pickBirthDate,
                      onPasswordValidation: _validatePassword,
                      onGenderChanged: (value) {
                        setState(() => _gender = value);
                      },
                      onTermsChanged: (value) {
                        setState(() => _termsAccepted = value ?? false);
                      },
                      onTogglePassword: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                      onToggleConfirmPassword: () {
                        setState(() {
                          _obscureConfirmPassword = !_obscureConfirmPassword;
                        });
                      },
                      onSubmit: _onSubmit,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RegisterFormCard extends StatelessWidget {
  const _RegisterFormCard({
    required this.formKey,
    required this.firstNameController,
    required this.lastNameController,
    required this.usernameController,
    required this.phoneController,
    required this.emailController,
    required this.birthDateController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.gender,
    required this.termsAccepted,
    required this.loading,
    required this.obscurePassword,
    required this.obscureConfirmPassword,
    required this.onPickBirthDate,
    required this.onPasswordValidation,
    required this.onGenderChanged,
    required this.onTermsChanged,
    required this.onTogglePassword,
    required this.onToggleConfirmPassword,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController usernameController;
  final TextEditingController phoneController;
  final TextEditingController emailController;
  final TextEditingController birthDateController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final String? gender;
  final bool termsAccepted;
  final bool loading;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final VoidCallback onPickBirthDate;
  final String? Function(String?) onPasswordValidation;
  final ValueChanged<String?> onGenderChanged;
  final ValueChanged<bool?> onTermsChanged;
  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirmPassword;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final useTwoColumns = width >= 760;

    Widget fields = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'UzGram hisobini yarating',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        if (useTwoColumns)
          Row(
            children: [
              Expanded(
                child: _NameField(
                  controller: firstNameController,
                  label: 'Ism',
                  errorText: 'Ismni kiriting',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _NameField(
                  controller: lastNameController,
                  label: 'Familiya',
                  errorText: 'Familiyani kiriting',
                ),
              ),
            ],
          )
        else ...[
          _NameField(
            controller: firstNameController,
            label: 'Ism',
            errorText: 'Ismni kiriting',
          ),
          const SizedBox(height: 12),
          _NameField(
            controller: lastNameController,
            label: 'Familiya',
            errorText: 'Familiyani kiriting',
          ),
        ],
        const SizedBox(height: 12),
        TextFormField(
          controller: usernameController,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Foydalanuvchi nomi (@username)',
            prefixText: '@',
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Foydalanuvchi nomini kiriting';
            }
            if (!RegExp(r'^[a-zA-Z0-9_.]+$').hasMatch(value)) {
              return 'Faqat lotin harflari, raqam, nuqta va pastki chiziqdan foydalaning';
            }
            if (value.length < 4) {
              return 'Foydalanuvchi nomi kamida 4 ta belgidan iborat bo‘lishi kerak';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        if (useTwoColumns)
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Telefon raqami',
                    hintText: '+998 ** *** ** **',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Telefon raqamini kiriting';
                    }
                    if (!RegExp(r'^\+?[0-9]{9,15}$').hasMatch(value)) {
                      return 'To‘g‘ri telefon raqamini kiriting';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Emailni kiriting';
                    }
                    if (!RegExp(
                      r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$",
                    ).hasMatch(value)) {
                      return 'To‘g‘ri email manzilini kiriting';
                    }
                    return null;
                  },
                ),
              ),
            ],
          )
        else ...[
          TextFormField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Telefon raqami',
              hintText: '+998 ** *** ** **',
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Telefon raqamini kiriting';
              }
              if (!RegExp(r'^\+?[0-9]{9,15}$').hasMatch(value)) {
                return 'To‘g‘ri telefon raqamini kiriting';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Email',
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Emailni kiriting';
              }
              if (!RegExp(
                r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$",
              ).hasMatch(value)) {
                return 'To‘g‘ri email manzilini kiriting';
              }
              return null;
            },
          ),
        ],
        const SizedBox(height: 12),
        if (useTwoColumns)
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: birthDateController,
                  readOnly: true,
                  onTap: onPickBirthDate,
                  decoration: const InputDecoration(
                    labelText: 'Tug‘ilgan sana',
                    hintText: 'kun.oy.yil',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Tug‘ilgan sanani tanlang';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: gender,
                  decoration: const InputDecoration(
                    labelText: 'Jins (ixtiyoriy)',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'male',
                      child: Text('Erkak'),
                    ),
                    DropdownMenuItem(
                      value: 'female',
                      child: Text('Ayol'),
                    ),
                    DropdownMenuItem(
                      value: 'other',
                      child: Text('Boshqa / aytmaslik'),
                    ),
                  ],
                  onChanged: onGenderChanged,
                ),
              ),
            ],
          )
        else ...[
          TextFormField(
            controller: birthDateController,
            readOnly: true,
            onTap: onPickBirthDate,
            decoration: const InputDecoration(
              labelText: 'Tug‘ilgan sana',
              hintText: 'kun.oy.yil',
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Tug‘ilgan sanani tanlang';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: gender,
            decoration: const InputDecoration(
              labelText: 'Jins (ixtiyoriy)',
            ),
            items: const [
              DropdownMenuItem(
                value: 'male',
                child: Text('Erkak'),
              ),
              DropdownMenuItem(
                value: 'female',
                child: Text('Ayol'),
              ),
              DropdownMenuItem(
                value: 'other',
                child: Text('Boshqa / aytmaslik'),
              ),
            ],
            onChanged: onGenderChanged,
          ),
        ],
        const SizedBox(height: 12),
        TextFormField(
          controller: passwordController,
          obscureText: obscurePassword,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: 'Parol',
            suffixIcon: IconButton(
              icon: Icon(
                obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
              onPressed: onTogglePassword,
            ),
          ),
          validator: onPasswordValidation,
        ),
        const SizedBox(height: 8),
        _PasswordStrengthIndicator(
          password: passwordController.text,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: confirmPasswordController,
          obscureText: obscureConfirmPassword,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: 'Parolni tasdiqlash',
            suffixIcon: IconButton(
              icon: Icon(
                obscureConfirmPassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
              onPressed: onToggleConfirmPassword,
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Parolni tasdiqlang';
            }
            if (value != passwordController.text) {
              return 'Parollar mos kelmadi';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: termsAccepted,
              onChanged: onTermsChanged,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                'Ro‘yxatdan o‘tish orqali siz UzGram foydalanish shartlari va maxfiylik siyosatiga rozilik bildirasiz.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade700,
                ),
              ),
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
              : const Text('Hisob yaratish'),
        ),
      ],
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: fields,
        ),
      ),
    );
  }
}

class _NameField extends StatelessWidget {
  const _NameField({
    required this.controller,
    required this.label,
    required this.errorText,
  });

  final TextEditingController controller;
  final String label;
  final String errorText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: label,
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return errorText;
        }
        return null;
      },
    );
  }
}

class _RegisterIntroPanel extends StatelessWidget {
  const _RegisterIntroPanel({
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFE8F1FF),
            Color(0xFFF5F7FA),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              Icons.verified_user_outlined,
              color: theme.colorScheme.primary,
              size: 32,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Yangi hisob yarating',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'UzGram’da shaxsiy profilingizni yarating, emailingizni tasdiqlang va kontentni faqat haqiqiy foydalanuvchi sifatida ulashing.',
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

class _PasswordStrengthIndicator extends StatelessWidget {
  const _PasswordStrengthIndicator({
    required this.password,
  });

  final String password;

  @override
  Widget build(BuildContext context) {
    int score = 0;
    if (password.length >= 8) score++;
    if (password.length >= 12) score++;
    if (RegExp(r'[A-Z]').hasMatch(password)) score++;
    if (RegExp(r'[0-9]').hasMatch(password)) score++;
    if (RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(password)) score++;

    String label = 'Parol kuchi: juda zaif';
    Color color = Colors.red.shade400;

    if (score >= 4) {
      label = 'Parol kuchi: yaxshi';
      color = Colors.green.shade600;
    } else if (score == 3) {
      label = 'Parol kuchi: o‘rtacha';
      color = Colors.orange.shade600;
    } else if (score == 2) {
      label = 'Parol kuchi: zaif';
      color = Colors.deepOrange.shade400;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: (score / 5).clamp(0, 1).toDouble(),
          backgroundColor: Colors.grey.shade200,
          color: color,
          minHeight: 4,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade700,
              ),
        ),
      ],
    );
  }
}

