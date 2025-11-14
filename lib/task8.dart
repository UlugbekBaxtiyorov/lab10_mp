import 'package:flutter/material.dart';

class CustomAnimatedButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget child;

  const CustomAnimatedButton({
    required this.onPressed,
    required this.child,
    super.key,
  });

  @override
  State<CustomAnimatedButton> createState() => _CustomAnimatedButtonState();
}

class _CustomAnimatedButtonState extends State<CustomAnimatedButton>
    with SingleTickerProviderStateMixin {
  double _buttonScale = 1.0;

  void _onTapDown(_) => setState(() => _buttonScale = 0.95);
  void _onTapUp(_) => setState(() => _buttonScale = 1.0);

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTapDown: _onTapDown,
    onTapUp: _onTapUp,
    onTapCancel: () => setState(() => _buttonScale = 1.0),
    onTap: widget.onPressed,
    child: AnimatedScale(
      scale: _buttonScale,
      duration: const Duration(milliseconds: 80),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: DefaultTextStyle(
          style: const TextStyle(color: Colors.white),
          child: widget.child,
        ),
      ),
    ),
  );
}