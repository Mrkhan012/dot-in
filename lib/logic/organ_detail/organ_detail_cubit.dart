import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/health_data.dart';
import '../../data/repositories/health_repository.dart';

part 'organ_detail_state.dart';

class OrganDetailCubit extends Cubit<OrganDetailState> {
  OrganDetailCubit(this._repository) : super(const OrganDetailLoading());

  final HealthRepository _repository;

  Future<void> load(String organId) async {
    emit(const OrganDetailLoading());
    try {
      final organ = await _repository.fetchOrgan(organId);
      final detail = await _repository.fetchOrganDetail(organId);
      if (isClosed) return;

      if (organ == null || detail == null) {
        emit(OrganDetailFailure('No data available for "$organId".'));
        return;
      }

      final markerIds = await _repository.resolveMarkerIds(
        detail.riskAssessment.metrics.map((m) => m.name),
      );
      if (isClosed) return;

      emit(
        OrganDetailLoaded(
          organ: organ,
          detail: detail,
          conditionIndex: 0,
          markerIds: markerIds,
        ),
      );
    } catch (error) {
      emit(OrganDetailFailure('Could not load organ data.\n$error'));
    }
  }

  void selectCondition(int index) {
    final current = state;
    if (current is! OrganDetailLoaded) return;
    if (index < 0 || index >= current.detail.conditions.length) return;
    if (index == current.conditionIndex) return;
    emit(current.copyWith(conditionIndex: index));
  }
}
