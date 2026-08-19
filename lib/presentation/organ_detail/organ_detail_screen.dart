import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/recommendation_card.dart';
import '../../core/widgets/risk_assessment_list.dart';
import '../../core/widgets/section_title.dart';
import '../../logic/organ_detail/organ_detail_cubit.dart';
import '../routes.dart';
import '../shared/condition_section.dart';
import '../shared/hero_stage.dart';
import '../shared/hub_scaffold.dart';
import '../shared/organ_hero.dart';
import '../shared/status_views.dart';

class OrganDetailScreen extends StatelessWidget {
  const OrganDetailScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<OrganDetailCubit, OrganDetailState>(
        builder: (context, state) => HubScaffold(
          title: switch (state) {
            OrganDetailLoaded(:final organ) => organ.name,
            _ => 'Phenotype',
          },
          tint: switch (state) {
            OrganDetailLoaded(:final condition) => condition.status.color,
            _ => null,
          },
          child: switch (state) {
            OrganDetailLoading() => const HubLoadingView(),
            OrganDetailFailure(:final message) => HubErrorView(
              message: message,
            ),
            OrganDetailLoaded() => _Content(state: state),
          },
        ),
      );
}

class _Content extends StatelessWidget {
  const _Content({required this.state});

  final OrganDetailLoaded state;

  @override
  Widget build(BuildContext context) {
    final detail = state.detail;
    final condition = state.condition;
    final cubit = context.read<OrganDetailCubit>();
    final gutter = 16.0.s(context);

    final recommendation = condition.recommendation ?? detail.recommendation;

    return ScrollConfiguration(
      behavior: const NoGlowBehavior(),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SectionTitle(
              detail.overviewTitle,
              padding: EdgeInsets.only(top: 6.s(context), bottom: 4.s(context)),
            ),
          ),
          SliverToBoxAdapter(
            child: HeroStage(
              callouts: detail.callouts,
              accent: state.organ.status.color,
              height: 300,
              artwork: OrganHero(organ: state.organ),
            ),
          ),
          if (state.hasMultipleConditions)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(gutter, 10.s(context), gutter, 0),
              sliver: SliverToBoxAdapter(
                child: ConditionSwitcher(
                  titles: [for (final c in detail.conditions) c.title],
                  selectedIndex: state.conditionIndex,
                  onChanged: cubit.selectCondition,
                ),
              ),
            ),
          SliverToBoxAdapter(
            child: ConditionSection(
              key: ValueKey(condition.title),
              title: condition.title,
              score: condition.score,
              accent: condition.status.color,
              statusLabel: condition.status.label,
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(gutter, 14.s(context), gutter, 0),
            sliver: SliverToBoxAdapter(
              child: RecommendationCard(
                recommendation: recommendation,
                strengths: detail.strengths,
                weaknesses: detail.weaknesses,
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              gutter,
              10.s(context),
              gutter,
              28.s(context),
            ),
            sliver: SliverToBoxAdapter(
              child: RiskAssessmentList(
                assessment: detail.riskAssessment,
                canOpen: (metric) => state.markerIdFor(metric.name) != null,
                onMetricTap: (metric) {
                  if (state.markerIdFor(metric.name) case final id?) {
                    AppRoutes.openMarker(context, id);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
