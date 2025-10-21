import 'package:ecommerce/src/features/controllers/onboarding_screen_controller/onboardinscreen_controller.dart';
import 'package:ecommerce/src/utils/constants/colors/colors.dart';
import 'package:ecommerce/src/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/sizes/sizes.dart';
import '../../../../utils/devies/device_utility.dart';
import 'package:get/get.dart';

class BottomButton extends StatelessWidget {
  const BottomButton({super.key});


  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingScreenController());
    final dark = JAppHelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: JDeviceUtility.getBottomNavigationBarHeight(),
      right: JAppSizes.defaultSpace,
      child: ElevatedButton(
        onPressed: () {controller.next();},
        style: ElevatedButton.styleFrom(shape: const CircleBorder(), backgroundColor: dark? JAppColors.primary:JAppColors.light, ),
        child: Icon(Iconsax.arrow_right_3),
      ),
    );
  }
}
