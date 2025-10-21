import 'package:ecommerce/src/features/screens/loginscreen/loginscreen.dart';
import 'package:ecommerce/src/features/screens/password_configuration/forgetpassword.dart';
import 'package:ecommerce/src/features/screens/successscreen/successscreen.dart';
import 'package:ecommerce/src/utils/constants/image_strings/image_strings.dart';
import 'package:ecommerce/src/utils/constants/sizes/sizes.dart';
import 'package:ecommerce/src/utils/constants/textstrings/text_strings.dart';
import 'package:ecommerce/src/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.offAll(() => Loginscreen()),
            icon: Icon(Icons.cancel),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(JAppSizes.defaultSpace),
          child: Column(
            children: [
              //image added successfully
              Image(
                image: AssetImage(JAppImageString.verificationImage),
                width: JAppHelperFunctions.screenWidth() * 0.6,
              ),
              //verification Text Message
              SizedBox(height: JAppSizes.spaceBetweenItems),
              Text(
                JTextString.verifyYourEmailAddress,
                style: Theme
                    .of(context)
                    .textTheme
                    .headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: JAppSizes.spaceBetweenItems),
              Text(
                JTextString.supportEmail,
                style: Theme
                    .of(context)
                    .textTheme
                    .bodyMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: JAppSizes.spaceBetweenItems),
              Text(
                JTextString.confirmEmailSubtitle,
                style: Theme
                    .of(context)
                    .textTheme
                    .bodySmall,
              ),
              SizedBox(height: JAppSizes.spaceBetweenItems),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () =>
                      Get.to(() =>
                          SuccessScreen(title: JTextString.yourAccount,
                            subtitle: JTextString.yourAccountSub,
                            image: JAppImageString.verificationImage,
                            onPressed
                            :() => Get.to(Loginscreen()),)),
                             child: Text(JTextString.continueSubmit),
                ),
              ),

              SizedBox(height: JAppSizes.spaceBetweenItems),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () =>Get.offAll(ForgetPassword()),
                  child: Text(JTextString.resendEmail),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
