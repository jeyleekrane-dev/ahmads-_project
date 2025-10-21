import 'package:ecommerce/src/features/screens/password_configuration/resetpassword.dart';
import 'package:ecommerce/src/utils/constants/SpacingStyle/spacing_style_with_padding.dart';
import 'package:ecommerce/src/utils/constants/image_strings/image_strings.dart';
import 'package:ecommerce/src/utils/constants/sizes/sizes.dart';
import 'package:ecommerce/src/utils/constants/textstrings/text_strings.dart';
import 'package:ecommerce/src/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: JSpacingWithPadding.paddingWithAppBarHeight,
          child:Column(
            children: [
              Image(image: AssetImage(JAppImageString.forgetPasswordScreen), width: JAppHelperFunctions.screenWidth() * 0.6,),
              SizedBox(height: JAppSizes.spaceBetweenItems,),
              Text(JTextString.forgetPasswordTitle, style: Theme.of(context).textTheme.headlineMedium,textAlign: TextAlign.center,),
              SizedBox(height: JAppSizes.spaceBetweenItems,),
              Text(JTextString.forgetPasswordSubtitle, style: Theme.of(context).textTheme.bodySmall,textAlign: TextAlign.center,),
              SizedBox(height: JAppSizes.spaceBetweenItems,),
              Form(child: TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Iconsax.lock,),
                  label: Text(JTextString.email),
                ),
              )),
              SizedBox(height: JAppSizes.spaceBetweenItems,),
              SizedBox(width: double.infinity, child: ElevatedButton(onPressed: ()=>Get.offAll(ResetPassword()), child:Text(JTextString.submit),),),


            ],
          )
          , ),

      ),
    );
  }
}
