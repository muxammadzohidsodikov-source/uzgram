import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/application/auth_controller.dart';
import '../../content/application/post_controller.dart';
import '../data/profile_stats.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    final user = authState.valueOrNull;
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 960;

    if (user == null) {
      return const SizedBox.shrink();
    }

    final profilePostsAsync = ref.watch(profilePostsProvider(user.id));

    return profilePostsAsync.when(
      data: (posts) {
        final stats = ProfileStats(postsCount: posts.length);

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFE3F2FD),
                          Color(0xFFF5F7FA),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          left: 20,
                          right: 20,
                          bottom: 20,
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 38,
                                backgroundColor:
                                    theme.colorScheme.primary.withOpacity(0.15),
                                child: Text(
                                  user.firstName.substring(0, 1).toUpperCase(),
                                  style: theme.textTheme.headlineMedium?.copyWith(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            user.fullName,
                                            style: theme.textTheme.titleLarge
                                                ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                        if (user.isVerifiedBadge) ...[
                                          const SizedBox(width: 8),
                                          Icon(
                                            Icons.verified,
                                            color: Colors.blue.shade700,
                                            size: 20,
                                          ),
                                        ],
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '@${user.username}',
                                      style:
                                          theme.textTheme.bodyMedium?.copyWith(
                                        color: Colors.grey.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (isWide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Column(
                            children: [
                              _StatsCard(stats: stats),
                              const SizedBox(height: 16),
                              _ActionButtonsRow(isWide: true),
                              const SizedBox(height: 16),
                              _PostsSection(
                                posts: posts,
                                theme: theme,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          flex: 3,
                          child: _AccountInfoCard(user: user),
                        ),
                      ],
                    )
                  else ...[
                    _StatsCard(stats: stats),
                    const SizedBox(height: 16),
                    _AccountInfoCard(user: user),
                    const SizedBox(height: 16),
                    _ActionButtonsRow(isWide: false),
                    const SizedBox(height: 16),
                    _PostsSection(
                      posts: posts,
                      theme: theme,
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => const Center(
        child: Text('Profil ma’lumotlarini yuklab bo‘lmadi'),
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({
    required this.stats,
  });

  final ProfileStats stats;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _StatColumn(label: 'Post', value: stats.postsCount),
            _StatColumn(label: 'Obunachilar', value: stats.followersCount),
            _StatColumn(label: 'Obunalar', value: stats.followingCount),
          ],
        ),
      ),
    );
  }
}

class _AccountInfoCard extends StatelessWidget {
  const _AccountInfoCard({
    required this.user,
  });

  final dynamic user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hisob ma’lumotlari',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            _ProfileInfoRow(label: 'Email', value: user.email),
            _ProfileInfoRow(label: 'Telefon', value: user.phone),
            _ProfileInfoRow(
              label: 'Maxfiy hisob',
              value: user.isPrivateAccount ? 'Ha' : 'Yo‘q',
            ),
            _ProfileInfoRow(
              label: 'Email holati',
              value: user.isEmailVerified ? 'Tasdiqlangan' : 'Tasdiqlanmagan',
              valueColor: user.isEmailVerified
                  ? Colors.green.shade700
                  : Colors.orange.shade700,
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButtonsRow extends StatelessWidget {
  const _ActionButtonsRow({
    required this.isWide,
  });

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final buttons = [
      Expanded(
        child: OutlinedButton(
          onPressed: () {},
          child: const Text('Profilni tahrirlash'),
        ),
      ),
      const SizedBox(width: 12, height: 12),
      Expanded(
        child: ElevatedButton(
          onPressed: () {},
          child: const Text('Saqlanganlar'),
        ),
      ),
    ];

    return isWide
        ? Row(children: buttons)
        : Column(
            children: [
              Row(children: buttons),
            ],
          );
  }
}

class _PostsSection extends StatelessWidget {
  const _PostsSection({
    required this.posts,
    required this.theme,
  });

  final List<dynamic> posts;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(
                Icons.grid_view_rounded,
                size: 36,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 12),
              Text(
                'Profilingiz hali bo‘sh',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Birinchi post yoki reels joylaganingizdan keyin ular shu yerda ko‘rinadi.',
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

    return Column(
      children: posts
          .map(
            (post) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.caption,
                        style: theme.textTheme.bodyLarge,
                      ),
                      if (post.location != null &&
                          post.location!.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          post.location!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.label,
    required this.value,
  });

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          '$value',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(label),
      ],
    );
  }
}

class _ProfileInfoRow extends StatelessWidget {
  const _ProfileInfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

