import 'package:flutter/material.dart';

class MascotIllustration extends StatelessWidget {
  const MascotIllustration({
    super.key,
    this.width = 150,
    this.height = 150,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Image.asset(
        'assets/images/mascot/roary_mascot.png',
        fit: BoxFit.contain,
        alignment: Alignment.bottomCenter,
      ),
    );
  }
}
