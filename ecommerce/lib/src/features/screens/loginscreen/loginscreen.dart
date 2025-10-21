import 'package:ecommerce/navigation_menu.dart';
import 'package:ecommerce/src/features/screens/password_configuration/forgetpassword.dart';
import 'package:ecommerce/src/utils/constants/SpacingStyle/spacing_style_with_padding.dart';
import 'package:ecommerce/src/utils/constants/image_strings/image_strings.dart';
import 'package:ecommerce/src/utils/constants/sizes/sizes.dart';
import 'package:ecommerce/src/utils/constants/textstrings/text_strings.dart';
import 'package:ecommerce/src/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';
import '../../../common/dividerwidget/divider.dart';
import '../../../common/facebook_and_google_container/facebandgoo.dart';
import '../createaccount/createaccount.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = JAppHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: JSpacingWithPadding.paddingWithAppBarHeight,
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image(
                    image: AssetImage(JAppImageString.logoScreen),
                    width: 150,
                  ),
                  SizedBox(height: JAppSizes.spaceBetweenItems),
                  Text(
                    JTextString.loginTitle,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    JTextString.loginSubTitle,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(height: JAppSizes.spaceBetweenItems),
                  Form(
                    child: Column(
                      children: [
                        TextFormField(
                          decoration: InputDecoration(
                            prefixIcon: Icon(Iconsax.user),
                            label: Text(JTextString.email),
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),
                        SizedBox(height: JAppSizes.spaceBetweenItems),
                        TextFormField(
                          decoration: InputDecoration(
                            suffixIcon: Icon(Iconsax.eye_slash),
                            prefixIcon: Icon(Iconsax.key),
                            label: Text(JTextString.password),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: JAppSizes.spaceBetweenSections / 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(value: true, onChanged: (value) {}),

                          Text(JTextString.rememberMe),
                        ],
                      ),
                      TextButton(
                        onPressed: () =>Get.to(ForgetPassword()),
                        child: Text(JTextString.forgetPassword),
                      ),
                    ],
                  ),
                  SizedBox(height: JAppSizes.spaceBetweenSections / 2),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () =>Get.to(()=>NavigationMenu()),
                      child: Text(JTextString.signIn),
                    ),
                  ),
                  SizedBox(height: JAppSizes.spaceBetweenItems),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () =>Get.to(CreateAccount()),
                      child: Text(JTextString.createAccount),
                    ),
                  ),
                  SizedBox(height: JAppSizes.spaceBetweenSections),
                  //what draws the line and has a text between it saying signup with
                  DividerWii(dark: dark, titleBetweenDivider: JTextString.orSignInWith,),
                  SizedBox(height: JAppSizes.spaceBetweenSections),
                  //this is both the google and the facebook image wrapped in a container.....
                  FaceBandGoog(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

