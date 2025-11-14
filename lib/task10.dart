import 'package:flutter/material.dart';

class EnhancedFormScreen extends StatefulWidget {
  const EnhancedFormScreen({super.key});
  @override
  State<EnhancedFormScreen> createState() => _EnhancedFormScreenState();
}

class _EnhancedFormScreenState extends State<EnhancedFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _validateEmailInput(String? v) {
    if (v == null || v.isEmpty) return 'Enter email';
    final pattern = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!pattern.hasMatch(v)) return 'Invalid email';
    return null;
  }

  String? _validatePasswordInput(String? v) {
    if (v == null || v.isEmpty) return 'Enter password';
    if (v.length < 6 || !RegExp(r'\d').hasMatch(v)) {
      return 'Min 6 chars + at least one number';
    }
    return null;
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Form valid!')));
    }
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(
      primarySwatch: Colors.teal,
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    ),
    home: Scaffold(
      appBar: AppBar(title: const Text('Polished Form')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: _emailController,
              validator: _validateEmailInput,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _passwordController,
              obscureText: true,
              validator: _validatePasswordInput,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _handleSubmit,
              child: const Text('Submit'),
            ),
          ]),
        ),
      ),
    ),
  );
}