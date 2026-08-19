import 'package:flutter/material.dart';

import '../../core/painters/callout_leader_painter.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/holo_platform.dart';
import '../../data/models/organ.dart';
import 'callout_pill.dart';

class HeroStage extends StatefulWidget {
  const HeroStage({
    super.key,
    required this.artwork,
    required this.callouts,
    required this.accent,
    this.height = 320,
    this.platformWidth = 210,
    this.onCalloutTap,
  });

  final Widget artwork;
  final List<OrganCallout> callouts;

  final Color accent;
  final double height;
  final double platformWidth;
  final void Function(OrganCallout callout)? onCalloutTap;

  @override
  State<HeroStage> createState() => _HeroStageState();
}

class _HeroStageState extends State<HeroStage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );

  late final Animation<double> _artwork = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.0, 0.45, curve: Curves.easeOutCubic),
  );

  late final Animation<double> _callouts = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.40, 1.0, curve: Curves.easeOut),
  );

  @override
  void initState() {
    super.initState();
    _controller.forward();
  }

  @override
  void didUpdateWidget(HeroStage old) {
    super.didUpdateWidget(old);

    if (old.callouts != widget.callouts) _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = widget.height.s(context);

    return SizedBox(
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _AmbientWash(accent: widget.accent),
          Positioned(
            bottom: 4.s(context),
            child: HoloPlatform(
              width: widget.platformWidth,
              accent: widget.accent,
            ),
          ),
          FadeTransition(
            opacity: _artwork,
            child: ScaleTransition(
              scale: Tween(begin: 0.88, end: 1.0).animate(_artwork),
              child: widget.artwork,
            ),
          ),
          _CalloutLayer(
            callouts: widget.callouts,
            reveal: _callouts,
            onCalloutTap: widget.onCalloutTap,
          ),
        ],
      ),
    );
  }
}

class _AmbientWash extends StatelessWidget {
  const _AmbientWash({required this.accent});

  final Color accent;

  @override
  Widget build(BuildContext context) => Positioned.fill(
    child: IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, 0.15),
            radius: 0.78,
            colors: [
              accent.withValues(alpha: 0.30),
              accent.withValues(alpha: 0.10),
              AppColors.black.withValues(alpha: 0),
            ],
            stops: const [0.0, 0.55, 1.0],
          ),
        ),
      ),
    ),
  );
}

class _CalloutLayer extends StatelessWidget {
  const _CalloutLayer({
    required this.callouts,
    required this.reveal,
    required this.onCalloutTap,
  });

  final List<OrganCallout> callouts;
  final Animation<double> reveal;
  final void Function(OrganCallout callout)? onCalloutTap;

  @override
  Widget build(BuildContext context) {
    if (callouts.isEmpty) return const SizedBox.shrink();
    final pill = CalloutPill.scaledSize(context);

    return Positioned.fill(
      child: AnimatedBuilder(
        animation: reveal,
        builder: (context, _) => Stack(
          children: [
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: CalloutLeaderPainter(
                    callouts: callouts,
                    pillSize: pill,
                    opacity: reveal.value,
                  ),
                ),
              ),
            ),
            for (final callout in callouts)
              Align(
                alignment: callout.position,
                child: Opacity(
                  opacity: reveal.value,
                  child: Transform.translate(
                    offset: Offset(
                      -callout.position.x * 10 * (1 - reveal.value),
                      0,
                    ),
                    child: CalloutPill(
                      callout: callout,
                      onTap: onCalloutTap == null
                          ? null
                          : () => onCalloutTap!(callout),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
