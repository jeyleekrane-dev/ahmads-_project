import 'package:ecommerce/src/features/controllers/onboarding_screen_controller/onboardinscreen_controller.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../utils/constants/colors/colors.dart';
import '../../../../utils/constants/sizes/sizes.dart';
import '../../../../utils/devies/device_utility.dart';
import '../../../../utils/helpers/helper_functions.dart';
import 'package:get/get.dart';
class SmoothPageIndicatorWidget extends StatelessWidget {
  const SmoothPageIndicatorWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =Get.put(OnboardingScreenController());
    final dark = JAppHelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: JDeviceUtility.getBottomNavigationBarHeight() + 25,
      left: JAppSizes.defaultSpace,
      child: SmoothPageIndicator(controller: controller.pageController, onDotClicked: controller.dotIndicator,
        count: 3,
        effect: ExpandingDotsEffect(
            dotHeight: 2,activeDotColor: dark ? JAppColors.white: JAppColors.dark),),);
  }
}

