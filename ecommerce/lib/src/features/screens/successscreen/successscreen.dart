import 'package:ecommerce/src/utils/constants/SpacingStyle/spacing_style_with_padding.dart';
import 'package:flutter/material.dart';
import '../../../utils/constants/sizes/sizes.dart';
import '../../../utils/constants/textstrings/text_strings.dart';
import '../../../utils/helpers/helper_functions.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.onPressed,
  });

  final String title, subtitle, image;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: JSpacingWithPadding.paddingWithAppBarHeight,
          child: Column(
            children: [
              //image added successfully
              Image(
                image: AssetImage(image),
                width: JAppHelperFunctions.screenWidth() * 0.6,
              ),
              //verification Text Message
              SizedBox(height: JAppSizes.spaceBetweenItems),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: JAppSizes.spaceBetweenItems),
              Text(
                JTextString.supportEmail,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: JAppSizes.spaceBetweenItems),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              SizedBox(height: JAppSizes.spaceBetweenItems),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed,
                  child: Text(JTextString.continueSubmit),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
