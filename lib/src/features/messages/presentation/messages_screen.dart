import 'package:flutter/material.dart';

import '../data/conversation_model.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const conversations = <ConversationModel>[];
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 960;

    if (conversations.isEmpty) {
      return Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isWide ? 1100 : 460),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: isWide
                ? Row(
                    children: [
                      Expanded(
                        child: _MessagesInfoPanel(theme: theme),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: _MessagesEmptyCard(),
                      ),
                    ],
                  )
                : const _MessagesEmptyCard(),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: conversations.length,
      itemBuilder: (context, index) {
        final item = conversations[index];
        return ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          tileColor: Colors.white,
          leading: CircleAvatar(
            child: Text(item.title.substring(0, 1).toUpperCase()),
          ),
          title: Text(item.title),
          subtitle: Text(item.lastMessage ?? 'Suhbat boshlanmagan'),
          trailing: item.unreadCount > 0
              ? CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.green.shade600,
                  child: Text(
                    '${item.unreadCount}',
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                )
              : null,
        );
      },
    );
  }
}

class _MessagesEmptyCard extends StatelessWidget {
  const _MessagesEmptyCard();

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
              backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
              child: Icon(
                Icons.forum_outlined,
                size: 32,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Hozircha xabarlar yo‘q',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Shaxsiy yoki guruh suhbati boshlaganingizdan keyin ular shu yerda ko‘rinadi.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Yangi suhbat'),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessagesInfoPanel extends StatelessWidget {
  const _MessagesInfoPanel({
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFEAF3FF),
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
              Icons.chat_bubble_outline,
              color: theme.colorScheme.primary,
              size: 32,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Xavfsiz suhbatlar',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'UzGram ichida shaxsiy va guruh suhbatlari, yozyapti holati, o‘qilgan xabar belgisi va media fayllar shu bo‘limda ishlaydi.',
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

