import 'package:flutter/material.dart';

class AuthHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 50);

    // Left curve
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height - 50,
      size.width * 0.4,
      size.height - 25,
    );

    // Center bottom point curve
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height,
      size.width * 0.6,
      size.height - 25,
    );

    // Right curve
    path.quadraticBezierTo(
      size.width * 0.75,
      size.height - 50,
      size.width,
      size.height - 50,
    );

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
