part of 'health_overview_cubit.dart';

enum HealthMode { genotype, phenotype }

sealed class HealthOverviewState extends Equatable {
  const HealthOverviewState();

  @override
  List<Object?> get props => const [];
}

final class HealthOverviewLoading extends HealthOverviewState {
  const HealthOverviewLoading();
}

final class HealthOverviewFailure extends HealthOverviewState {
  const HealthOverviewFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class HealthOverviewLoaded extends HealthOverviewState {
  const HealthOverviewLoaded({
    required this.overview,
    required this.mode,
    required this.seriesId,
  });

  final HealthOverview overview;
  final HealthMode mode;

  final String seriesId;

  ChartSeries get series => overview.chart.series.firstWhere(
    (s) => s.id == seriesId,
    orElse: () => overview.chart.series.first,
  );

  HealthOverviewLoaded copyWith({HealthMode? mode, String? seriesId}) =>
      HealthOverviewLoaded(
        overview: overview,
        mode: mode ?? this.mode,
        seriesId: seriesId ?? this.seriesId,
      );

  @override
  List<Object?> get props => [overview, mode, seriesId];
}
