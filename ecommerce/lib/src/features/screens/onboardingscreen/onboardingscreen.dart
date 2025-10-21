import 'package:ecommerce/src/features/screens/onboardingscreen/skip_widget/skip.dart';
import 'package:ecommerce/src/features/screens/onboardingscreen/smooth_page_indicator/smoothpage.dart';
//import 'package:ecommerce/src/utils/constants/sizes/sizes.dart';
import 'package:ecommerce/src/utils/constants/textstrings/text_strings.dart';
//import 'package:ecommerce/src/utils/devies/device_utility.dart';
//import 'package:ecommerce/src/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import '../../../utils/constants/image_strings/image_strings.dart';
import '../../controllers/onboarding_screen_controller/onboardinscreen_controller.dart';
import 'Floating_action_abutton/floating.dart';
import 'onboarding_widgets/onboarding_widgets.dart';
//import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingScreenController());
    return Scaffold(
      body: Stack(
        children: [
          //this are the pages of the onboarding_screen
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.pageIndicator,
            children: [
              OnboardingWidget(
                image: JAppImageString.onboardingScreen1,
                title: JTextString.onBoardingTitle1,
                subtitle: JTextString.onBoardingSubTitle1,
              ),
              OnboardingWidget(
                image: JAppImageString.onboardingScreen2,
                title: JTextString.onBoardingTitle2,
                subtitle: JTextString.onBoardingSubTitle2,
              ),
              OnboardingWidget(
                image: JAppImageString.onboardingScreen3,
                title: JTextString.onBoardingTitle3,
                subtitle: JTextString.onBoardingSubTitle3,
              ),
            ],
          ),
          //this holds the skip button
          SkipOnboardingButton(),
          //the is the smooth page indicator widgets...
          SmoothPageIndicatorWidget(),
          BottomButton(),
        ],
      ),
    );
  }
}

