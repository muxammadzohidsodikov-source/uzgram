import 'package:flutter/material.dart';

import '../../auth/data/auth_user.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({
    super.key,
    required this.user,
  });

  final AuthUser user;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _bioController;
  late final TextEditingController _websiteController;
  bool _isPrivate = false;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController(text: widget.user.firstName);
    _lastNameController = TextEditingController(text: widget.user.lastName);
    _bioController = TextEditingController(text: widget.user.bio ?? '');
    _websiteController = TextEditingController(text: widget.user.website ?? '');
    _isPrivate = widget.user.isPrivateAccount;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _bioController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profilni tahrirlash'),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: isWide ? 1040 : 720),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(child: _ProfileMediaCard()),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 2,
                        child: _ProfileEditForm(
                          firstNameController: _firstNameController,
                          lastNameController: _lastNameController,
                          bioController: _bioController,
                          websiteController: _websiteController,
                          isPrivate: _isPrivate,
                          onPrivateChanged: (value) {
                            setState(() => _isPrivate = value);
                          },
                        ),
                      ),
                    ],
                  )
                else ...[
                  const _ProfileMediaCard(),
                  const SizedBox(height: 16),
                  _ProfileEditForm(
                    firstNameController: _firstNameController,
                    lastNameController: _lastNameController,
                    bioController: _bioController,
                    websiteController: _websiteController,
                    isPrivate: _isPrivate,
                    onPrivateChanged: (value) {
                      setState(() => _isPrivate = value);
                    },
                  ),
                ],
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Profilni saqlash backend ulangandan keyin faollashadi',
                        ),
                      ),
                    );
                  },
                  child: const Text('O‘zgarishlarni saqlash'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileMediaCard extends StatelessWidget {
  const _ProfileMediaCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Media',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 140,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  colors: [Color(0xFFE3F2FD), Color(0xFFF5F7FA)],
                ),
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -24),
              child: Align(
                alignment: Alignment.center,
                child: CircleAvatar(
                  radius: 42,
                  backgroundColor: theme.colorScheme.primary.withOpacity(0.15),
                  child: Icon(
                    Icons.person_outline,
                    color: theme.colorScheme.primary,
                    size: 36,
                  ),
                ),
              ),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Profil rasmini yangilash'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Muqova rasmini yangilash'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileEditForm extends StatelessWidget {
  const _ProfileEditForm({
    required this.firstNameController,
    required this.lastNameController,
    required this.bioController,
    required this.websiteController,
    required this.isPrivate,
    required this.onPrivateChanged,
  });

  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController bioController;
  final TextEditingController websiteController;
  final bool isPrivate;
  final ValueChanged<bool> onPrivateChanged;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final useTwoColumns = width >= 760;
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Asosiy ma’lumotlar',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            if (useTwoColumns)
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: firstNameController,
                      decoration: const InputDecoration(labelText: 'Ism'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: lastNameController,
                      decoration: const InputDecoration(labelText: 'Familiya'),
                    ),
                  ),
                ],
              )
            else ...[
              TextField(
                controller: firstNameController,
                decoration: const InputDecoration(labelText: 'Ism'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: lastNameController,
                decoration: const InputDecoration(labelText: 'Familiya'),
              ),
            ],
            const SizedBox(height: 12),
            TextField(
              controller: bioController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Bio',
                hintText: 'O‘zingiz haqingizda qisqacha yozing',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: websiteController,
              decoration: const InputDecoration(
                labelText: 'Veb-sayt',
                hintText: 'https://sayt.uz',
              ),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              value: isPrivate,
              onChanged: onPrivateChanged,
              contentPadding: EdgeInsets.zero,
              title: const Text('Maxfiy hisob'),
              subtitle: const Text(
                'Faqat tasdiqlangan obunachilar postlaringizni ko‘ra oladi',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

