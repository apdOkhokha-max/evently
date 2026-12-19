import 'package:flutter/material.dart';

class LangButton extends StatelessWidget {
  final Widget child;
  final bool selected;
  final VoidCallback onTap;

  const LangButton({
    super.key,
    required this.child,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF4A7AE8);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? primary : primary.withValues(alpha: 0.5),
          ),
        ),
        child: DefaultTextStyle(
          style: TextStyle(
            color: Colors.white,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
          child: IconTheme(
            data: const IconThemeData(color: Colors.white, size: 25),
            child: child,
          ),
        ),
      ),
    );
  }
}