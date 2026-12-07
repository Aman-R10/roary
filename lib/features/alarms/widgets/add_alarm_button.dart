import 'package:flutter/material.dart';

class AddAlarmButton extends StatelessWidget {
  const AddAlarmButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  static const double _size = 62;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: _size,
        height: _size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(scheme.primary, Colors.white, 0.18)!,
              scheme.primary,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: scheme.primary.withValues(alpha: 0.4),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Icon(
          Icons.add_rounded,
          size: 34,
          color: scheme.onPrimary,
        ),
      ),
    );
  }
}