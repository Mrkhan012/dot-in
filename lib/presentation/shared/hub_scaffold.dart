import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../logic/organ_panel/organ_panel_cubit.dart';
import '../panel/organ_metrics_panel.dart';
import '../routes.dart';

class HubScaffold extends StatelessWidget {
  const HubScaffold({
    super.key,
    required this.title,
    required this.child,
    this.tint,
    this.showBack = true,
  });

  final String title;
  final Widget child;

  final Color? tint;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final canPop = showBack && Navigator.of(context).canPop();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(title),
        leading: canPop
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                onPressed: Navigator.of(context).pop,
                tooltip: 'Back',
              )
            : _MenuButton(),
        actions: [if (canPop) _MenuButton() else SizedBox(width: 8.s(context))],
      ),
      body: Stack(
        children: [
          if (tint case final tint?) _BottomWash(tint: tint),
          SafeArea(bottom: false, child: child),
          OrganMetricsPanel(
            onOrganSelected: (organ) {
              context.read<OrganPanelCubit>().selectOrgan(organ.id);
              AppRoutes.openOrgan(context, organ.id);
            },
            onMarkerSelected: (markerId) {
              context.read<OrganPanelCubit>().dismiss();
              AppRoutes.openMarker(context, markerId);
            },
          ),
        ],
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) => IconButton(
    icon: const Icon(Icons.grid_view_rounded, size: 20),
    tooltip: 'Metrics',
    onPressed: context.read<OrganPanelCubit>().open,
  );
}

class _BottomWash extends StatelessWidget {
  const _BottomWash({required this.tint});

  final Color tint;

  @override
  Widget build(BuildContext context) => Positioned.fill(
    child: IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: AppColors.ambientWash(tint.withValues(alpha: 0.30)),
        ),
      ),
    ),
  );
}
