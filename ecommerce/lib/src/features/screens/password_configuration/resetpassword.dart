import 'package:ecommerce/src/features/screens/loginscreen/loginscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/SpacingStyle/spacing_style_with_padding.dart';
import '../../../utils/constants/image_strings/image_strings.dart';
import '../../../utils/constants/sizes/sizes.dart';
import '../../../utils/constants/textstrings/text_strings.dart';
import '../../../utils/helpers/helper_functions.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.to(Loginscreen()),
            icon: Icon(Icons.cancel),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: JSpacingWithPadding.paddingWithAppBarHeight,
          child: Column(
            children: [
              Image(
                image: AssetImage(JAppImageString.verificationImage),
                width: JAppHelperFunctions.screenWidth() * 0.6,
              ),
              SizedBox(height: JAppSizes.spaceBetweenItems),
              Text(
                JTextString.emailSent,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: JAppSizes.spaceBetweenItems),
              Text(
                JTextString.forgetPasswordSubtitle,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: JAppSizes.spaceBetweenItems),

              SizedBox(height: JAppSizes.spaceBetweenItems),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.offAll(Loginscreen()) ,
                  child: Text(JTextString.done),
                ),
              ),
            ],
          ),
        ),
      ),
    );

  }
}
