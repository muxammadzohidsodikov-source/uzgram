import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class VerificationResultScreen extends StatelessWidget {
  const VerificationResultScreen({
    super.key,
    required this.success,
    required this.expired,
  });

  final bool success;
  final bool expired;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 960;
    final title = success
        ? 'Email muvaffaqiyatli tasdiqlandi'
        : expired
            ? 'Tasdiqlash havolasi muddati tugagan'
            : 'Tasdiqlash amalga oshmadi';
    final subtitle = success
        ? 'Endi UzGram imkoniyatlaridan to‘liq foydalanishingiz mumkin.'
        : expired
            ? 'Yangi tasdiqlash havolasini so‘rab qayta urinib ko‘ring.'
            : 'Havola noto‘g‘ri yoki ishlamayapti. Qayta urinib ko‘ring.';
    final icon = success
        ? Icons.verified_outlined
        : expired
            ? Icons.schedule_outlined
            : Icons.error_outline;
    final color = success
        ? Colors.green.shade600
        : expired
            ? Colors.orange.shade600
            : Colors.red.shade500;

    return Scaffold(
      appBar: AppBar(title: const Text('Tasdiqlash holati')),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: isWide ? 980 : 460),
              child: isWide
                  ? Row(
                      children: [
                        Expanded(
                          child: _VerificationResultInfoPanel(
                            theme: theme,
                            color: color,
                            icon: icon,
                            title: title,
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _VerificationResultCard(
                            theme: theme,
                            color: color,
                            icon: icon,
                            title: title,
                            subtitle: subtitle,
                          ),
                        ),
                      ],
                    )
                  : _VerificationResultCard(
                      theme: theme,
                      color: color,
                      icon: icon,
                      title: title,
                      subtitle: subtitle,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _VerificationResultCard extends StatelessWidget {
  const _VerificationResultCard({
    required this.theme,
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final ThemeData theme;
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 34,
              backgroundColor: color.withOpacity(0.12),
              child: Icon(icon, color: color, size: 34),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.go('/kirish'),
              child: const Text('Kirish sahifasiga o‘tish'),
            ),
          ],
        ),
      ),
    );
  }
}

class _VerificationResultInfoPanel extends StatelessWidget {
  const _VerificationResultInfoPanel({
    required this.theme,
    required this.color,
    required this.icon,
    required this.title,
  });

  final ThemeData theme;
  final Color color;
  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: color.withOpacity(0.08),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'UzGram hisob xavfsizligi jarayonida barcha tasdiqlash va holat natijalari sizga aniq ko‘rsatiladi.',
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

