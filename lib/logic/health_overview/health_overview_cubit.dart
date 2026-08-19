import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/health_data.dart';
import '../../data/repositories/health_repository.dart';

part 'health_overview_state.dart';

class HealthOverviewCubit extends Cubit<HealthOverviewState> {
  HealthOverviewCubit(this._repository) : super(const HealthOverviewLoading());

  final HealthRepository _repository;

  Future<void> load() async {
    emit(const HealthOverviewLoading());
    try {
      final overview = await _repository.fetchOverview();
      emit(
        HealthOverviewLoaded(
          overview: overview,
          mode: HealthMode.phenotype,
          seriesId: overview.chart.series.first.id,
        ),
      );
    } catch (error) {
      emit(HealthOverviewFailure('Could not load health data.\n$error'));
    }
  }

  void selectMode(HealthMode mode) {
    final current = state;
    if (current is! HealthOverviewLoaded || current.mode == mode) return;
    emit(current.copyWith(mode: mode));
  }

  void selectSeries(String seriesId) {
    final current = state;
    if (current is! HealthOverviewLoaded || current.seriesId == seriesId) {
      return;
    }
    emit(current.copyWith(seriesId: seriesId));
  }
}
