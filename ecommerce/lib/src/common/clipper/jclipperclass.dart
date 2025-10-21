import 'package:flutter/material.dart';

import '../curved_edges_clip/curved_egs.dart';
class JClipPath extends StatelessWidget {
  const JClipPath({
    super.key, this.child,
  });

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: JCustomCurvedEdges(),
      child: child
    );
  }
}
