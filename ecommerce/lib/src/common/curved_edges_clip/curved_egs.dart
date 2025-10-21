import 'package:flutter/material.dart';

class JCustomCurvedEdges extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path =Path();
    path.lineTo(0, size.height);

    final firstPoint = Offset(0, size.height - 20);
    final lastPoint = Offset(30, size.height - 20);

    path.quadraticBezierTo(firstPoint.dx, firstPoint.dy, lastPoint.dx, lastPoint.dy);

    final secondFirstCurved =Offset(0, size.height -20);
    final secondLastCurved = Offset(size.width-30, size.height-20);

    path.quadraticBezierTo(secondFirstCurved.dx, secondFirstCurved.dy, secondLastCurved.dx, secondLastCurved.dy);

    final thirdFirstCurved =Offset(size.width, size.height -20);
    final thirdLastCurved = Offset(size.width, size.height);
    path.quadraticBezierTo(thirdFirstCurved.dx, thirdFirstCurved.dy, thirdLastCurved.dx, thirdLastCurved.dy);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    // TODO: implement shouldReclip
    return true;
  }

}