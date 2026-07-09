import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 960;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: isWide ? 1100 : 760),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Izlash',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        labelText: 'Foydalanuvchi, mavzu yoki heshteg qidiring',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Expanded(
                    child: _SearchPlaceholderCard(
                      title: 'Trend mavzular',
                      subtitle:
                          'Kelajakda ommabop heshteglar va mavzular shu bo‘limda ko‘rinadi.',
                      icon: Icons.trending_up_rounded,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _SearchPlaceholderCard(
                      title: 'Topilgan foydalanuvchilar',
                      subtitle:
                          'Qidiruv natijalari chiqqanda profillar shu yerda ro‘yxatlanadi.',
                      icon: Icons.people_alt_outlined,
                    ),
                  ),
                ],
              )
            else ...const [
              _SearchPlaceholderCard(
                title: 'Trend mavzular',
                subtitle:
                    'Kelajakda ommabop heshteglar va mavzular shu bo‘limda ko‘rinadi.',
                icon: Icons.trending_up_rounded,
              ),
              SizedBox(height: 16),
              _SearchPlaceholderCard(
                title: 'Topilgan foydalanuvchilar',
                subtitle:
                    'Qidiruv natijalari chiqqanda profillar shu yerda ro‘yxatlanadi.',
                icon: Icons.people_alt_outlined,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SearchPlaceholderCard extends StatelessWidget {
  const _SearchPlaceholderCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
              child: Icon(icon, color: theme.colorScheme.primary),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

