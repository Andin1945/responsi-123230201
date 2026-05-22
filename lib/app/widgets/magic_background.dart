import 'package:flutter/material.dart';

class MagicBackground extends StatelessWidget {
  final Widget child;

  const MagicBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topRight,
          radius: 1.4,
          colors: [
            Color(0xff39245F),
            Color(0xff0F0A1F),
          ],
        ),
      ),
      child: child,
    );
  }
}
