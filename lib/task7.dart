import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});
  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final _nameController = TextEditingController();
  final _photoUrlController = TextEditingController();
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final user = FirebaseAuth.instance.currentUser;
    _nameController.text = user?.displayName ?? '';
    _photoUrlController.text = user?.photoURL ?? '';
  }

  Future<void> _handleUpdate() async {
    setState(() => _isSaving = true);
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await user.updateDisplayName(_nameController.text.trim());
        await user.updatePhotoURL(_photoUrlController.text.trim());
        await user.reload();
      }
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Profile updated')));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Profile Update')),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        TextField(
          controller: _nameController,
          decoration: const InputDecoration(labelText: 'Display Name'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _photoUrlController,
          decoration: const InputDecoration(labelText: 'Photo URL'),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _isSaving ? null : _handleUpdate,
          child: _isSaving
              ? const CircularProgressIndicator()
              : const Text('Update'),
        ),
        const SizedBox(height: 20),
        Builder(builder: (_) {
          final user = FirebaseAuth.instance.currentUser;
          return Column(children: [
            Text('Current: ${user?.displayName ?? "(none)"}'),
            const SizedBox(height: 8),
            user?.photoURL != null && user!.photoURL!.isNotEmpty
                ? Image.network(
              user.photoURL!,
              height: 64,
              width: 64,
              errorBuilder: (_, __, ___) => const Icon(Icons.person),
            )
                : const Icon(Icons.person, size: 64),
          ]);
        }),
      ]),
    ),
  );
}