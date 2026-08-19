import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/app_typography.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.padding});

  final String text;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) => Padding(
    padding: padding ?? EdgeInsets.symmetric(vertical: 14.s(context)),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: AppTypography.sectionTitle.copyWith(
        fontSize: AppTypography.sectionTitle.fontSize!.s(context),
      ),
    ),
  );
}
