import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Controller that captures any [SmartShareCardCanvas] into crisp PNG bytes
/// ready for `share_plus`, gallery export, or WhatsApp sharing.
class SmartShareCardController {
  final GlobalKey boundaryKey = GlobalKey();

  /// Captures the mounted [SmartShareCardCanvas] into PNG bytes.
  ///
  /// Uses [pixelRatio] = `3.0` by default for sharp WhatsApp / Status cards.
  /// Returns `null` if the widget is not currently mounted or laid out.
  Future<Uint8List?> capturePng({double pixelRatio = 3.0}) async {
    final context = boundaryKey.currentContext;
    if (context == null) return null;
    final renderObject = context.findRenderObject();
    if (renderObject is! RenderRepaintBoundary) return null;

    final image = await renderObject.toImage(pixelRatio: pixelRatio);
    try {
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  }
}

/// Wraps a share card template inside a [RepaintBoundary] linked to
/// [controller] with fixed card width so exported PNGs have consistent framing.
class SmartShareCardCanvas extends StatelessWidget {
  const SmartShareCardCanvas({
    super.key,
    required this.controller,
    required this.child,
    this.width = 360,
  });

  final SmartShareCardController controller;
  final Widget child;
  final double width;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      key: controller.boundaryKey,
      child: SizedBox(
        width: width,
        child: child,
      ),
    );
  }
}
