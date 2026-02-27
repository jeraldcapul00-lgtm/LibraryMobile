import 'package:flutter/material.dart';

class GradientButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onPressed;
  final Gradient gradient;
  final double height;

  const GradientButton({
    Key? key,
    required this.child,
    required this.onPressed,
    this.gradient = const LinearGradient(
      colors: [Colors.blue, Colors.orange],
    ),
    this.height = 48,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(24),
        ),
        alignment: Alignment.center,
        child: DefaultTextStyle(
          style: const TextStyle(color: Colors.white, fontSize: 16),
          child: child,
        ),
      ),
    );
  }
}
