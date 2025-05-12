import 'package:flutter/material.dart';

class TicketClipper extends CustomClipper<Path> {
  final double position;

  final double radius;

  TicketClipper([this.position = 60, this.radius = 15]);

  @override
  Path getClip(Size size) {
    Path path = Path();

    path.lineTo(0.0, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0.0);

    path.addOval(
        Rect.fromCircle(center: Offset(0.0, position), radius: radius));
    path.addOval(
        Rect.fromCircle(center: Offset(size.width, position), radius: radius));

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
