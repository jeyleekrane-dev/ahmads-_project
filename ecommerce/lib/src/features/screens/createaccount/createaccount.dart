import 'package:ecommerce/src/common/dividerwidget/divider.dart';
import 'package:ecommerce/src/common/facebook_and_google_container/facebandgoo.dart';
import 'package:ecommerce/src/features/screens/verification_screen/verification_screen.dart';
import 'package:ecommerce/src/utils/constants/sizes/sizes.dart';
import 'package:ecommerce/src/utils/constants/textstrings/text_strings.dart';
import 'package:ecommerce/src/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';

import '../../../utils/constants/colors/colors.dart';

class CreateAccount extends StatelessWidget {
  const CreateAccount({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = JAppHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(JAppSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Text(
              //   JTextString.createAccount,
              //   style: Theme.of(context).textTheme.bodyMedium,
              // ),
              SizedBox(height: JAppSizes.spaceBetweenSections),
              Form(
                child: Column(
                  //added a row of name and full name.....
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            expands: false,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Iconsax.user_add4),
                              label: Text(JTextString.firstName),
                            ),
                            keyboardType: TextInputType.text,
                          ),
                        ),
                        SizedBox(width: 10.0),
                        Expanded(
                          child: TextFormField(
                            expands: false,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Iconsax.user_add4),
                              label: Text(JTextString.lastName),
                            ),
                            keyboardType: TextInputType.text,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: JAppSizes.spaceBetweenInputField),
                    TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.user),
                        label: Text(JTextString.userName),
                      ),
                    ),
                    SizedBox(height: JAppSizes.spaceBetweenInputField),
                    TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.send1),
                        label: Text(JTextString.email),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: JAppSizes.spaceBetweenInputField),
                    TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.call),
                        label: Text(JTextString.phoneNumber),
                      ),
                      keyboardType: TextInputType.numberWithOptions(
                        signed: true,
                        decimal: false,
                      ),
                    ),
                    SizedBox(height: JAppSizes.spaceBetweenInputField),
                    TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.lock),
                        suffixIcon: Icon(Iconsax.eye_slash),
                        label: Text(JTextString.password),
                      ),
                      obscureText: true,
                    ),
                  ],
                ),
              ),
              SizedBox(height: JAppSizes.spaceBetweenSections),
              Row(
                children: [
                  SizedBox(
                    height: 24.0,
                    width: 24.0,
                    child: Checkbox(value: true, onChanged: (value) {}),
                  ),
                  SizedBox(width: 3.0),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "${JTextString.iAgreeTo} ",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        TextSpan(
                          text: "${JTextString.privacyPolicy} ",
                          style: Theme.of(context).textTheme.bodyMedium!.apply(
                            color: dark ? JAppColors.white : JAppColors.primary,

                            decorationColor:
                                dark ? JAppColors.white : JAppColors.primary,
                          ),
                        ),
                        TextSpan(
                          text: " ${JTextString.and} ",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),

                        TextSpan(
                          text: "${JTextString.termsAndCondition} ",
                          style: Theme.of(context).textTheme.bodyMedium!.apply(
                            color: dark ? JAppColors.white : JAppColors.primary,
                            decoration: TextDecoration.underline,
                            decorationColor:
                                dark ? JAppColors.white : JAppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: JAppSizes.spaceBetweenItems),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () =>Get.to(VerificationScreen()),
                  child: Text(JTextString.submit1),
                ),
              ),
              SizedBox(height: JAppSizes.spaceBetweenItems,),
              //divider placed...
              DividerWii(dark: dark, titleBetweenDivider: JTextString.orSignUpWith),
              SizedBox(height: JAppSizes.spaceBetweenItems,),
              FaceBandGoog(),

              //social media placed ad well..
            ],
          ),
        ),
      ),
    );
  }
}
