import 'package:flutter/material.dart';

import '../../../utils/constants/colors/colors.dart';
class JCircularContainer extends StatelessWidget {
  const JCircularContainer({
    super.key,  this.width = 400, this.height =400,  this.radius=400,  this.padding = 0, this.child, this.backgroundColor= JAppColors.white,
  });
  final  double width;
  final double height;
  final double radius;
  final double padding;
  final Widget? child;
  final Color backgroundColor;


  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(0.0),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          color: backgroundColor),
      child: child,

    );
  }
}
