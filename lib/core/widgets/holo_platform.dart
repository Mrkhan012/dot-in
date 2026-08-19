import 'package:flutter/material.dart';

import '../painters/holo_platform_painter.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class HoloPlatform extends StatefulWidget {
  const HoloPlatform({
    super.key,
    this.width = 190,
    this.accent = AppColors.cyan,
  });

  final double width;
  final Color accent;

  @override
  State<HoloPlatform> createState() => _HoloPlatformState();
}

class _HoloPlatformState extends State<HoloPlatform>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 18),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = widget.width.s(context);

    return RepaintBoundary(
      child: SizedBox(
        width: width,
        height: width * 0.42,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: HoloPlatformPainter(
              rotation: _controller.value,
              accent: widget.accent,
            ),
          ),
        ),
      ),
    );
  }
}
