import 'package:ecommerce/src/utils/constants/sizes/sizes.dart';
import 'package:ecommerce/src/utils/devies/device_utility.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class JAppBar extends StatelessWidget implements PreferredSizeWidget {
  const JAppBar({
    super.key,
    this.title,
    this.showBackArrow = true,
    this.leadingIcon,
    this.action,
    this.leadingOnPressed,
  });

  final Widget? title;
  final bool showBackArrow;
  final IconData? leadingIcon;
  final List<Widget>? action;
  final VoidCallback? leadingOnPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: JAppSizes.md),
      child: AppBar(
        automaticallyImplyLeading: false,
        leading:
            showBackArrow
                ? IconButton(
                  onPressed: () => Get.back,
                  icon: Icon(Icons.arrow_left),
                )
                : IconButton(
                  onPressed: leadingOnPressed,
                  icon: Icon(leadingIcon),
                ),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(JDeviceUtility.getAppBarHeight());
}
