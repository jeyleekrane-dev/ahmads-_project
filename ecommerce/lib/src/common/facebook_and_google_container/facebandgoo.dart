import 'package:flutter/material.dart';

import '../../utils/constants/colors/colors.dart';
import '../../utils/constants/image_strings/image_strings.dart';
import '../../utils/constants/sizes/sizes.dart';
class FaceBandGoog extends StatelessWidget {
  const FaceBandGoog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: JAppColors.lightGrey),
            borderRadius: BorderRadius.circular(100),
          ),

          child: IconButton(
            onPressed: () {},
            icon: Image(
              width: JAppSizes.iconLg,
              height: JAppSizes.iconLg,
              image: AssetImage(JAppImageString.googleImage),
            ),
          ),
        ),
        SizedBox(width: 10.0,),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: JAppColors.lightGrey),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: () {},
            icon: Image(
              width: JAppSizes.iconLg,
              height: JAppSizes.iconLg,
              image: AssetImage(JAppImageString.facebookImage),
            ),
          ),
        ),
      ],
    );
  }
}

