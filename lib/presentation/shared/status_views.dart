import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/app_typography.dart';

class HubLoadingView extends StatelessWidget {
  const HubLoadingView({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: SizedBox(
      width: 28,
      height: 28,
      child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.cyan),
    ),
  );
}

class HubErrorView extends StatelessWidget {
  const HubErrorView({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: EdgeInsets.all(28.s(context)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.error_outline_rounded,
            color: AppColors.red,
            size: 34.s(context),
          ),
          SizedBox(height: 12.s(context)),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTypography.body14.copyWith(
              fontSize: AppTypography.body14.fontSize!.s(context),
            ),
          ),
          if (onRetry case final retry?) ...[
            SizedBox(height: 16.s(context)),
            TextButton(
              onPressed: retry,
              style: TextButton.styleFrom(foregroundColor: AppColors.cyan),
              child: const Text('Try again'),
            ),
          ],
        ],
      ),
    ),
  );
}
