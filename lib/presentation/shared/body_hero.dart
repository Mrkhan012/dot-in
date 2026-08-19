import 'package:flutter/material.dart';

import '../../core/painters/body_silhouette_painter.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/organ.dart';

class BodyHero extends StatefulWidget {
  const BodyHero({
    super.key,
    required this.organs,
    required this.selectedOrganId,
    required this.onOrganTap,
    this.height = 300,
  });

  final List<Organ> organs;

  final String? selectedOrganId;
  final ValueChanged<Organ> onOrganTap;
  final double height;

  static const Map<String, ({Alignment at, double size})> _anatomy = {
    'brain': (at: Alignment(0.00, -0.94), size: 0.11),
    'lungs': (at: Alignment(0.02, -0.44), size: 0.17),
    'heart': (at: Alignment(-0.13, -0.47), size: 0.12),
    'bones': (at: Alignment(0.00, -0.10), size: 0.22),
    'stomach': (at: Alignment(-0.17, -0.16), size: 0.13),
    'kidneys': (at: Alignment(0.19, -0.11), size: 0.13),
    'intestine': (at: Alignment(0.00, 0.10), size: 0.17),
  };

  @override
  State<BodyHero> createState() => _BodyHeroState();
}

class _BodyHeroState extends State<BodyHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = widget.height.s(context);
    final width = height * 0.62;

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => CustomPaint(
                  painter: BodySilhouettePainter(
                    accent: AppColors.cyan,
                    progress: 1,
                    scanline: _controller.value,
                  ),
                ),
              ),
            ),
          ),
          for (final organ in widget.organs)
            if (BodyHero._anatomy[organ.id] case final spot?)
              Align(
                alignment: spot.at,
                child: _OrganSpot(
                  organ: organ,
                  size: height * spot.size,
                  selected: organ.id == widget.selectedOrganId,
                  onTap: () => widget.onOrganTap(organ),
                ),
              ),
        ],
      ),
    );
  }
}

class _OrganSpot extends StatelessWidget {
  const _OrganSpot({
    required this.organ,
    required this.size,
    required this.selected,
    required this.onTap,
  });

  final Organ organ;
  final double size;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = organ.status.color;

    return Semantics(
      button: true,
      label: '${organ.name}, ${organ.status.label}',
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedScale(
          scale: selected ? 1.18 : 1.0,
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 320),
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: selected ? 0.75 : 0.35),
                  blurRadius: selected ? 22 : 12,
                  spreadRadius: selected ? 2 : 0,
                ),
              ],
            ),
            child: Image.asset(
              organ.icon,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.medium,
              errorBuilder: (context, _, _) =>
                  Icon(Icons.blur_circular, size: size * 0.7, color: accent),
            ),
          ),
        ),
      ),
    );
  }
}
