import 'package:flutter/material.dart';
import '../../../../utils/constants/sizes/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';


class OnboardingWidget extends StatelessWidget {
  const OnboardingWidget({
    super.key, required this.image, required this.title, required this.subtitle,
  });
  final String image, title, subtitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(JAppSizes.defaultSpace),
      child: Column(
        children: [
          Image(
            image: AssetImage(image),
            width: JAppHelperFunctions.screenWidth() * 0.8,
            height: JAppHelperFunctions.screenHeight() * 0.6,
          ),
          SizedBox(height: JAppSizes.defaultSpace-10),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),

        ],
      ),
    );
  }
}
