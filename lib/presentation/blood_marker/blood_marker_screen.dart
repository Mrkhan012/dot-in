import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/marker_gauge.dart';
import '../../data/models/health_data.dart';
import '../../logic/blood_marker/blood_marker_cubit.dart';
import '../shared/hub_scaffold.dart';
import '../shared/status_views.dart';

class BloodMarkerScreen extends StatelessWidget {
  const BloodMarkerScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<BloodMarkerCubit, BloodMarkerState>(
        builder: (context, state) => HubScaffold(
          title: switch (state) {
            BloodMarkerLoaded(:final marker) => marker.name,
            _ => 'Blood Metrics',
          },
          tint: switch (state) {
            BloodMarkerLoaded(:final marker) => marker.status.color,
            _ => null,
          },
          child: switch (state) {
            BloodMarkerLoading() => const HubLoadingView(),
            BloodMarkerFailure(:final message) => HubErrorView(
              message: message,
            ),
            BloodMarkerLoaded() => _Content(state: state),
          },
        ),
      );
}

class _Content extends StatelessWidget {
  const _Content({required this.state});

  final BloodMarkerLoaded state;

  @override
  Widget build(BuildContext context) {
    final marker = state.marker;
    final gutter = 16.0.s(context);

    return ScrollConfiguration(
      behavior: const NoGlowBehavior(),
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(gutter, 8.s(context), gutter, 0),
            sliver: SliverList.list(
              children: [
                _Reading(marker: marker),
                SizedBox(height: 4.s(context)),
                Center(
                  child: MarkerGauge(
                    bands: marker.bands,
                    needleFraction: marker.needleFraction,
                  ),
                ),
                SizedBox(height: 10.s(context)),
                Center(child: _Badge(marker: marker)),
                SizedBox(height: 22.s(context)),
                _RangesGrid(ranges: marker.ranges),
                SizedBox(height: 22.s(context)),
                _ImpactAccordion(state: state),
                SizedBox(height: 22.s(context)),
                _About(title: marker.aboutTitle, body: marker.aboutBody),
                SizedBox(height: 28.s(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Reading extends StatelessWidget {
  const _Reading({required this.marker});

  final BloodMarker marker;

  @override
  Widget build(BuildContext context) {
    final accent = marker.status.color;

    return Column(
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: AppTypography.markerValue.copyWith(
              fontSize: AppTypography.markerValue.fontSize!.s(context),
            ),
            children: [
              TextSpan(text: marker.value),
              TextSpan(
                text: ' ${marker.unit}',
                style: AppTypography.body14.copyWith(
                  fontSize: 13.0.s(context),
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
        Text(
          marker.verdict,
          style: AppTypography.cardTitle.copyWith(
            fontSize: 13.0.s(context),
            color: accent,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.marker});

  final BloodMarker marker;

  @override
  Widget build(BuildContext context) {
    final accent = marker.status.color;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.s(context),
        vertical: 8.s(context),
      ),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(22.s(context)),
        border: Border.all(color: accent.withValues(alpha: 0.75)),
        boxShadow: [
          BoxShadow(color: accent.withValues(alpha: 0.22), blurRadius: 16),
        ],
      ),
      child: Text(
        marker.badge,
        style: AppTypography.cardTitle.copyWith(
          fontSize: 13.0.s(context),
          color: accent,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _RangesGrid extends StatelessWidget {
  const _RangesGrid({required this.ranges});

  final List<RangeRow> ranges;

  @override
  Widget build(BuildContext context) {
    final gap = 8.0.s(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'RANGES',
          style: AppTypography.eyebrow.copyWith(
            fontSize: AppTypography.eyebrow.fontSize!.s(context),
          ),
        ),
        SizedBox(height: 10.s(context)),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = (constraints.maxWidth - gap) / 2;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final range in ranges)
                  SizedBox(
                    width: width,
                    child: _RangeTile(range: range),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _RangeTile extends StatelessWidget {
  const _RangeTile({required this.range});

  final RangeRow range;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(
      horizontal: 10.s(context),
      vertical: 9.s(context),
    ),
    decoration: BoxDecoration(
      color: AppColors.surface.withValues(alpha: 0.5),
      borderRadius: BorderRadius.circular(8.s(context)),
      border: Border.all(color: AppColors.hairline),
    ),
    child: Row(
      children: [
        Container(
          width: 10.s(context),
          height: 10.s(context),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: range.color,
            boxShadow: [
              BoxShadow(
                color: range.color.withValues(alpha: 0.55),
                blurRadius: 8,
              ),
            ],
          ),
        ),
        SizedBox(width: 8.s(context)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                range.range,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.rowTitle.copyWith(
                  fontSize: 11.5.s(context),
                ),
              ),
              Text(
                range.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.rowSubtitle.copyWith(
                  fontSize: AppTypography.rowSubtitle.fontSize!.s(context),
                  color: range.color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _ImpactAccordion extends StatelessWidget {
  const _ImpactAccordion({required this.state});

  final BloodMarkerLoaded state;

  @override
  Widget build(BuildContext context) {
    final marker = state.marker;
    final cubit = context.read<BloodMarkerCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          marker.impactTitle,
          style: AppTypography.cardTitle.copyWith(
            fontSize: 14.0.s(context),
            height: 1.35,
          ),
        ),
        SizedBox(height: 10.s(context)),
        for (var i = 0; i < marker.impactFactors.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: 8.s(context)),
            child: _ImpactRow(
              factor: marker.impactFactors[i],
              expanded: state.expandedIndex == i,
              onTap: () => cubit.toggleFactor(i),
            ),
          ),
      ],
    );
  }
}

class _ImpactRow extends StatelessWidget {
  const _ImpactRow({
    required this.factor,
    required this.expanded,
    required this.onTap,
  });

  final ImpactFactor factor;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(10.s(context));

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 260),
          padding: EdgeInsets.symmetric(
            horizontal: 12.s(context),
            vertical: 11.s(context),
          ),
          decoration: BoxDecoration(
            borderRadius: radius,
            color: expanded
                ? AppColors.cyan.withValues(alpha: 0.07)
                : AppColors.surface.withValues(alpha: 0.5),
            border: Border.all(
              color: expanded
                  ? AppColors.cyan.withValues(alpha: 0.6)
                  : AppColors.hairline,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      factor.title,
                      style: AppTypography.rowTitle.copyWith(
                        fontSize: AppTypography.rowTitle.fontSize!.s(context),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.s(context)),
                  AnimatedRotation(
                    turns: expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 260),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 20.s(context),
                      color: expanded ? AppColors.cyan : AppColors.textMuted,
                    ),
                  ),
                ],
              ),

              ClipRect(
                child: AnimatedSize(
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: expanded
                      ? Padding(
                          padding: EdgeInsets.only(top: 8.s(context)),
                          child: Text(
                            factor.detail,
                            style: AppTypography.body14.copyWith(
                              fontSize: AppTypography.body14.fontSize!.s(
                                context,
                              ),
                            ),
                          ),
                        )
                      : const SizedBox(width: double.infinity),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _About extends StatelessWidget {
  const _About({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: AppTypography.eyebrow.copyWith(
          fontSize: AppTypography.eyebrow.fontSize!.s(context),
        ),
      ),
      SizedBox(height: 8.s(context)),
      Text(
        body,
        style: AppTypography.body14.copyWith(
          fontSize: AppTypography.body14.fontSize!.s(context),
        ),
      ),
    ],
  );
}
