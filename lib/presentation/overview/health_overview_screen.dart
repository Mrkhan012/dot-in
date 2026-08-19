import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/recommendation_card.dart';
import '../../core/widgets/section_title.dart';
import '../../core/widgets/segmented_toggle.dart';
import '../../data/models/health_data.dart';
import '../../logic/health_overview/health_overview_cubit.dart';
import '../../logic/organ_panel/organ_panel_cubit.dart';
import '../routes.dart';
import '../shared/body_hero.dart';
import '../shared/condition_section.dart';
import '../shared/genomic_card.dart';
import '../shared/hero_stage.dart';
import '../shared/hub_scaffold.dart';
import '../shared/neuro_chart_card.dart';
import '../shared/status_views.dart';

class HealthOverviewScreen extends StatelessWidget {
  const HealthOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) => HubScaffold(
    title: 'Phenotype',
    showBack: false,
    child: BlocBuilder<HealthOverviewCubit, HealthOverviewState>(
      builder: (context, state) => switch (state) {
        HealthOverviewLoading() => const HubLoadingView(),
        HealthOverviewFailure(:final message) => HubErrorView(
          message: message,
          onRetry: context.read<HealthOverviewCubit>().load,
        ),
        HealthOverviewLoaded() => _Content(state: state),
      },
    ),
  );
}

class _Content extends StatelessWidget {
  const _Content({required this.state});

  final HealthOverviewLoaded state;

  @override
  Widget build(BuildContext context) {
    final overview = state.overview;
    final cubit = context.read<HealthOverviewCubit>();
    final immuneAccent = overview.immuneStatus.color;
    final gutter = 16.0.s(context);

    return ScrollConfiguration(
      behavior: const NoGlowBehavior(),
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(gutter, 8.s(context), gutter, 0),
            sliver: SliverToBoxAdapter(
              child: Center(
                child: SegmentedToggle(
                  labels: const ['Genotype', 'Phenotype'],
                  selectedIndex: state.mode.index,
                  width: 230,
                  onChanged: (index) =>
                      cubit.selectMode(HealthMode.values[index]),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: SectionTitle(overview.title)),
          SliverToBoxAdapter(child: _BodyStage(callouts: overview.callouts)),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(gutter, 4.s(context), gutter, 0),
            sliver: SliverToBoxAdapter(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 340),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeIn,
                layoutBuilder: (current, previous) => Stack(
                  alignment: Alignment.topCenter,
                  children: [...previous, ?current],
                ),
                child: switch (state.mode) {
                  HealthMode.phenotype => NeuroChartCard(
                    key: const ValueKey('phenotype'),
                    chart: overview.chart,
                    series: state.series,
                    onSeriesChanged: cubit.selectSeries,
                  ),
                  HealthMode.genotype => GenomicCard(
                    key: const ValueKey('genotype'),
                    insight: overview.genomic,
                  ),
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: ConditionSection(
              title: overview.immuneTitle,
              score: overview.immuneScore,
              accent: immuneAccent,
              statusLabel: overview.immuneStatus.label,
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              gutter,
              14.s(context),
              gutter,
              28.s(context),
            ),
            sliver: SliverToBoxAdapter(
              child: RecommendationCard(
                recommendation: overview.immuneRecommendation,
                strengths: overview.strengths,
                weaknesses: overview.weaknesses,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BodyStage extends StatelessWidget {
  const _BodyStage({required this.callouts});

  final List<OrganCallout> callouts;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<OrganPanelCubit, OrganPanelState>(
        builder: (context, panel) => HeroStage(
          callouts: callouts,
          accent: AppColors.cyan,
          height: 340,
          platformWidth: 230,
          artwork: BodyHero(
            organs: panel.sections.isEmpty
                ? const []
                : panel.sections.first.organs,
            selectedOrganId: panel.selectedOrganId,
            onOrganTap: (organ) {
              context.read<OrganPanelCubit>().selectOrgan(organ.id);
              AppRoutes.openOrgan(context, organ.id);
            },
          ),
        ),
      );
}
