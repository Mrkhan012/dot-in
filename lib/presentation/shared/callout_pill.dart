import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/organ.dart';

class CalloutPill extends StatelessWidget {
  const CalloutPill({super.key, required this.callout, this.onTap});

  final OrganCallout callout;
  final VoidCallback? onTap;

  static const Size size = Size(122, 52);

  static Size scaledSize(BuildContext context) =>
      Size(size.width.s(context), size.height.s(context));

  @override
  Widget build(BuildContext context) {
    final accent = callout.status.color;
    final box = scaledSize(context);
    final radius = BorderRadius.circular(6.s(context));

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: box.width,
        height: box.height,
        padding: EdgeInsets.symmetric(
          horizontal: 7.s(context),
          vertical: 5.s(context),
        ),
        decoration: BoxDecoration(
          color: AppColors.black.withValues(alpha: 0.82),
          borderRadius: radius,
          border: Border.all(color: accent, width: 1.1),
          boxShadow: [
            BoxShadow(color: accent.withValues(alpha: 0.30), blurRadius: 10),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                callout.text,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.callout.copyWith(
                  fontSize: AppTypography.callout.fontSize!.s(context),
                ),
              ),
            ),
            if (callout.link case final link?) ...[
              SizedBox(height: 2.s(context)),
              Text(
                link,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.callout.copyWith(
                  fontSize: 7.0.s(context),
                  fontWeight: FontWeight.w700,
                  color: accent,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
