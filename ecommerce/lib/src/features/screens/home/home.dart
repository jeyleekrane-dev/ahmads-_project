
import 'package:ecommerce/src/common/the_first_child_inserted_into_the_clip/container_clip.dart';

import 'package:flutter/material.dart';

import '../../../common/clipper/jclipperclass.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        child: Column(
          children: [
            //header creation custom shapes .....
            JClipPath(child: ContainerClip()),

          ],
        ),
      ),
    );
  }
}
