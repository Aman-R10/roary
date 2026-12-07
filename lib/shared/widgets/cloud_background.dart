import 'package:flutter/material.dart';

class _CloudSpec {
  const _CloudSpec({
    required this.index,
    required this.alignment,
    required this.widthFactor,
    this.opacity = 0.9,
    this.flip = false,
  });

  final int index; // cloud_<index>.png
  final Alignment alignment; // -1..1 position inside the background
  final double widthFactor; // cloud width as a fraction of screen width
  final double opacity;
  final bool flip;
}

/// Edit this list to change which clouds appear and where.
const List<_CloudSpec> _clouds = [
  // back layer: big and faint, bleeding off the top edges
  _CloudSpec(index: 1, alignment: Alignment(-1.3, -0.45), widthFactor: 0.50, opacity: 0.55),
  _CloudSpec(index: 4, alignment: Alignment(1.3, -0.50), widthFactor: 0.50, opacity: 0.55, flip: true),

  // middle layer: flanking the lion
  _CloudSpec(index: 7, alignment: Alignment(-1.15, 0.10), widthFactor: 0.42, opacity: 0.85),
  _CloudSpec(index: 9, alignment: Alignment(1.15, 0.05), widthFactor: 0.42, opacity: 0.85, flip: true),

  // low layer: peeking beside the card's top corners
  _CloudSpec(index: 12, alignment: Alignment(-0.85, 0.80), widthFactor: 0.35, opacity: 0.7),
  _CloudSpec(index: 3, alignment: Alignment(0.85, 0.85), widthFactor: 0.35, opacity: 0.7, flip: true),
];

class CloudBackground extends StatelessWidget {
  const CloudBackground({super.key, this.height = 380});

  final double height;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return IgnorePointer(
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (rect) => const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white, Colors.white, Colors.transparent],
          stops: [0.0, 0.55, 1.0],
        ).createShader(rect),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final screenWidth = constraints.maxWidth;

              return Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  // sky gradient
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            scheme.secondary.withValues(alpha: 0.28),
                            scheme.secondary.withValues(alpha: 0),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // clouds
                  for (final c in _clouds)
                    Align(
                      alignment: c.alignment,
                      child: Opacity(
                        opacity: c.opacity,
                        child: Transform.flip(
                          flipX: c.flip,
                          child: Image.asset(
                            'assets/images/clouds/cloud ${c.index}.png',
                            width: screenWidth * c.widthFactor,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}