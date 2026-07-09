import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/application/auth_controller.dart';
import '../application/post_controller.dart';
import '../data/post_repository.dart';

class CreatePostScreen extends ConsumerStatefulWidget {
  const CreatePostScreen({super.key});

  @override
  ConsumerState<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends ConsumerState<CreatePostScreen> {
  final _captionController = TextEditingController();
  final _locationController = TextEditingController();
  final _hashtagsController = TextEditingController();
  final _mentionsController = TextEditingController();
  bool _isSaving = false;
  bool _isPublishing = false;

  @override
  void dispose() {
    _captionController.dispose();
    _locationController.dispose();
    _hashtagsController.dispose();
    _mentionsController.dispose();
    super.dispose();
  }

  Future<void> _saveDraft() async {
    setState(() => _isSaving = true);
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() => _isSaving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Post qoralama holatda saqlandi'),
      ),
    );
  }

  List<String> _splitTags(String value, {required String prefixToTrim}) {
    return value
        .split(RegExp(r'[\s,]+'))
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .map((item) => item.startsWith(prefixToTrim) ? item.substring(1) : item)
        .where((item) => item.isNotEmpty)
        .toList();
  }

  Future<void> _publish() async {
    final user = ref.read(authControllerProvider).valueOrNull;
    if (user == null) return;

    if (_captionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Post uchun kamida matn kiriting'),
        ),
      );
      return;
    }

    setState(() => _isPublishing = true);
    try {
      await ref.read(postControllerProvider.notifier).createPost(
            CreatePostRequest(
              authorId: user.id,
              caption: _captionController.text,
              location: _locationController.text,
              hashtags: _splitTags(
                _hashtagsController.text,
                prefixToTrim: '#',
              ),
              mentions: _splitTags(
                _mentionsController.text,
                prefixToTrim: '@',
              ),
            ),
          );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Post muvaffaqiyatli joylandi'),
        ),
      );
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString().replaceFirst('Exception: ', '')),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isPublishing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Post yaratish'),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: isWide ? 1080 : 720),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _MediaCard(theme: theme),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _DetailsCard(
                          captionController: _captionController,
                          locationController: _locationController,
                          hashtagsController: _hashtagsController,
                          mentionsController: _mentionsController,
                        ),
                      ),
                    ],
                  )
                else ...[
                  _MediaCard(theme: theme),
                  const SizedBox(height: 16),
                  _DetailsCard(
                    captionController: _captionController,
                    locationController: _locationController,
                    hashtagsController: _hashtagsController,
                    mentionsController: _mentionsController,
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _isSaving ? null : _saveDraft,
                        child: _isSaving
                            ? const Text('Saqlanmoqda...')
                            : const Text('Qoralama saqlash'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _isPublishing ? null : _publish,
                        child: _isPublishing
                            ? const Text('Joylanmoqda...')
                            : const Text('Joylash'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MediaCard extends StatelessWidget {
  const _MediaCard({
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Media yuklash',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              height: 260,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade300),
                color: const Color(0xFFF8FAFC),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 40,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 12),
                  const Text('Rasm yoki video tanlang'),
                  const SizedBox(height: 6),
                  Text(
                    'Ko‘p rasmli postlar ham qo‘llab-quvvatlanadi',
                    style: TextStyle(color: Colors.grey.shade700),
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

class _DetailsCard extends StatelessWidget {
  const _DetailsCard({
    required this.captionController,
    required this.locationController,
    required this.hashtagsController,
    required this.mentionsController,
  });

  final TextEditingController captionController;
  final TextEditingController locationController;
  final TextEditingController hashtagsController;
  final TextEditingController mentionsController;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: captionController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Matn',
                hintText: 'Nima haqida ulashmoqchisiz?',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: locationController,
              decoration: const InputDecoration(
                labelText: 'Joylashuv',
                hintText: 'Masalan: Toshkent',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: hashtagsController,
              decoration: const InputDecoration(
                labelText: 'Heshteglar',
                hintText: '#sayohat #hayot',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: mentionsController,
              decoration: const InputDecoration(
                labelText: 'Eslashlar',
                hintText: '@dostim @hamkor',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

