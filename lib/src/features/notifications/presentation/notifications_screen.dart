import 'package:flutter/material.dart';

import '../data/notification_item.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const notifications = <NotificationItem>[];
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 960;

    if (notifications.isEmpty) {
      return Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isWide ? 1100 : 460),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: isWide
                ? Row(
                    children: [
                      const Expanded(
                        child: _NotificationsEmptyCard(),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _NotificationsInfoPanel(theme: theme),
                      ),
                    ],
                  )
                : const _NotificationsEmptyCard(),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final item = notifications[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: item.isRead
                  ? Colors.grey.shade200
                  : Colors.green.withOpacity(0.15),
              child: Icon(
                Icons.notifications,
                color: item.isRead ? Colors.grey.shade600 : Colors.green.shade700,
              ),
            ),
            title: Text(item.title),
            subtitle: Text(item.description),
          ),
        );
      },
    );
  }
}

class _NotificationsEmptyCard extends StatelessWidget {
  const _NotificationsEmptyCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 34,
              backgroundColor: Colors.green.withOpacity(0.1),
              child: Icon(
                Icons.notifications_none_rounded,
                size: 32,
                color: Colors.green.shade700,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Bildirishnomalar bo‘sh',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Layk, izoh, obuna va xabar yangilanishlari shu yerda ko‘rinadi.',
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

class _NotificationsInfoPanel extends StatelessWidget {
  const _NotificationsInfoPanel({
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: const Color(0xFFE8F5E9),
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
              Icons.notifications_active_outlined,
              color: Colors.green.shade700,
              size: 32,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Real vaqt bildirishnomalari',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Yoqdi, izoh, javob, obuna, xabar va hikoya bilan bog‘liq barcha yangilanishlar shu bo‘limga keladi.',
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

