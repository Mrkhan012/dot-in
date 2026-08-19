import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/organ.dart';

class OrganHero extends StatefulWidget {
  const OrganHero({super.key, required this.organ, this.size = 168});

  final Organ organ;
  final double size;

  @override
  State<OrganHero> createState() => _OrganHeroState();
}

class _OrganHeroState extends State<OrganHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  )..repeat(reverse: true);

  late final Animation<double> _breath = Tween(
    begin: 0.97,
    end: 1.03,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size.s(context);
    final accent = widget.organ.status.color;

    return RepaintBoundary(
      child: ScaleTransition(
        scale: _breath,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: accent.withValues(alpha: 0.40), blurRadius: 40),
            ],
          ),
          child: Hero(
            tag: 'organ-${widget.organ.id}',
            child: Image.asset(
              widget.organ.hero,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
              errorBuilder: (context, _, _) => Icon(
                Icons.favorite,
                size: size * 0.6,
                color: accent.withValues(alpha: 0.8),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
