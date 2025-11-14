import 'package:flutter/material.dart';

class LoadingIndicatorScreen extends StatefulWidget {
  const LoadingIndicatorScreen({super.key});
  @override
  State<LoadingIndicatorScreen> createState() => _LoadingIndicatorScreenState();
}

class _LoadingIndicatorScreenState extends State<LoadingIndicatorScreen> {
  bool _isLoading = false;

  Future<void> _handleSimulate() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isLoading = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Done!')));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Loading Demo')),
    body: Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ElevatedButton(
          onPressed: _isLoading ? null : _handleSimulate,
          child: _isLoading
              ? const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
              : const Text('Start'),
        ),
        const SizedBox(height: 12),
        Text(_isLoading ? 'Loading...' : 'Idle'),
      ]),
    ),
  );
}