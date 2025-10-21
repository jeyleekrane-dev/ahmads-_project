import 'package:flutter/material.dart';
import '../../utils/constants/colors/colors.dart';


class DividerWii extends StatelessWidget {
  const DividerWii({
    super.key,
    required this.dark,
    required this.titleBetweenDivider
  });

  final bool dark;
final String titleBetweenDivider;
  @override
  Widget build(BuildContext context) {
    return Row(
      //this hold the sign in with model
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Divider(
            thickness: 2.6,
            indent: 10,
            endIndent: 10,
            color: dark ? JAppColors.lightGrey : JAppColors.grey,
          ),
        ),
        Text(
          titleBetweenDivider,
          style: Theme.of(context).textTheme.labelMedium,
        ),
        Flexible(
          child: Divider(
            thickness: 2.6,
            indent: 10,
            endIndent: 10,
            color: dark ? JAppColors.lightGrey : JAppColors.grey,
          ),
        ),
      ],
    );
  }
}
