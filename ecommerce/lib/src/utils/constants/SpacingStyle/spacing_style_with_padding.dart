import 'package:ecommerce/src/utils/constants/sizes/sizes.dart';
import 'package:flutter/material.dart';
class JSpacingWithPadding{
  JSpacingWithPadding._();
  static const EdgeInsetsGeometry paddingWithAppBarHeight = EdgeInsets.only(
    top: JAppSizes.appBarHeight,
    left: JAppSizes.defaultSpace,
    bottom: JAppSizes.defaultSpace,
    right: JAppSizes.defaultSpace,
  );
}