import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/auth_controller.dart';
import '../data/auth_user.dart';

class EmailVerificationScreen extends ConsumerStatefulWidget {
  const EmailVerificationScreen({
    super.key,
    required this.user,
  });

  final AuthUser user;

  @override
  ConsumerState<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState
    extends ConsumerState<EmailVerificationScreen> {
  bool _sending = false;
  bool _confirming = false;

  Future<void> _resend() async {
    setState(() => _sending = true);
    try {
      await ref.read(authControllerProvider.notifier).resendVerificationEmail();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tasdiqlash emaili qayta yuborildi'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _sending = false);
      }
    }
  }

  Future<void> _confirm() async {
    setState(() => _confirming = true);
    try {
      await ref.read(authControllerProvider.notifier).confirmEmailForDemo();
    } finally {
      if (mounted) {
        setState(() => _confirming = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 960;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Email tasdiqlash'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: isWide ? 980 : 460),
              child: isWide
                  ? Row(
                      children: [
                        Expanded(
                          child: _VerificationInfoPanel(theme: theme),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _VerificationCard(
                            theme: theme,
                            email: widget.user.email,
                            sending: _sending,
                            confirming: _confirming,
                            onConfirm: _confirm,
                            onResend: _resend,
                            onSignOut: () {
                              ref.read(authControllerProvider.notifier).signOut();
                            },
                          ),
                        ),
                      ],
                    )
                  : _VerificationCard(
                      theme: theme,
                      email: widget.user.email,
                      sending: _sending,
                      confirming: _confirming,
                      onConfirm: _confirm,
                      onResend: _resend,
                      onSignOut: () {
                        ref.read(authControllerProvider.notifier).signOut();
                      },
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _VerificationCard extends StatelessWidget {
  const _VerificationCard({
    required this.theme,
    required this.email,
    required this.sending,
    required this.confirming,
    required this.onConfirm,
    required this.onResend,
    required this.onSignOut,
  });

  final ThemeData theme;
  final String email;
  final bool sending;
  final bool confirming;
  final VoidCallback onConfirm;
  final VoidCallback onResend;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CircleAvatar(
              radius: 34,
              backgroundColor: theme.colorScheme.primary.withOpacity(0.12),
              child: Icon(
                Icons.mark_email_read_outlined,
                size: 34,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Emailingizni tasdiqlang',
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '$email manziliga tasdiqlash havolasi yuborildi. Hisobingiz faollashishi uchun havolani bosing.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Text(
                'Muhim: email tasdiqlanmaguncha ilovaga to‘liq kira olmaysiz.',
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: confirming ? null : onConfirm,
              child: confirming
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(Colors.white),
                      ),
                    )
                  : const Text('Tasdiqladim'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: sending ? null : onResend,
              child: sending
                  ? const Text('Yuborilmoqda...')
                  : const Text('Emailni qayta yuborish'),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: onSignOut,
              child: const Text('Hisobdan chiqish'),
            ),
          ],
        ),
      ),
    );
  }
}

class _VerificationInfoPanel extends StatelessWidget {
  const _VerificationInfoPanel({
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
            Color(0xFFEAF4FF),
            Color(0xFFF5F7FA),
          ],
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
              Icons.mail_lock_outlined,
              color: theme.colorScheme.primary,
              size: 32,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Hisob xavfsizligi',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'UzGram barcha hisoblar uchun email tasdiqlashni talab qiladi. Bu usul soxta ro‘yxatdan o‘tishlarni kamaytiradi va profilingizni himoya qiladi.',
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

