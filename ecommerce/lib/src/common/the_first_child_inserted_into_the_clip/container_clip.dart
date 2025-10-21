import 'package:flutter/material.dart';

import '../../utils/constants/colors/colors.dart';
import '../custom_shapes/circular-container_custome_sharep/circular_container_shape.dart';
class ContainerClip extends StatelessWidget {
  const ContainerClip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: JAppColors.primary,
      padding: const EdgeInsets.all(0.0),
      child: SizedBox(
        height: 400,
        child: Stack(
          children: [
            Positioned(top: 150,right:-250, child:JCircularContainer(backgroundColor: JAppColors.textWhite.withValues(alpha: 0.1, blue: 0.1,green: 0.1,red: 0.1),)),
            Positioned(top: 100,right:-300, child:JCircularContainer(backgroundColor: JAppColors.textWhite.withValues(alpha: 0.1, blue: 0.1,green: 0.1,red: 0.1,))),

          ],
        ),
      ),
    );
  }
}
