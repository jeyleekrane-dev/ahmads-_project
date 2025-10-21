import 'package:ecommerce/src/features/controllers/onboarding_screen_controller/onboardinscreen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/sizes/sizes.dart';
import '../../../../utils/constants/textstrings/text_strings.dart';
import '../../../../utils/devies/device_utility.dart';
class SkipOnboardingButton extends StatelessWidget {
  const SkipOnboardingButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingScreenController());
    return Positioned(
      top: JDeviceUtility.getAppBarHeight(),
      right: JAppSizes.defaultSpace,
      child: TextButton(
        onPressed: () =>controller.skip(),
        child: Text(JTextString.skipButton),
      ),
    );
  }
}
