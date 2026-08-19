import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/health_data.dart';
import '../../data/repositories/health_repository.dart';

part 'blood_marker_state.dart';

class BloodMarkerCubit extends Cubit<BloodMarkerState> {
  BloodMarkerCubit(this._repository) : super(const BloodMarkerLoading());

  final HealthRepository _repository;

  Future<void> load(String markerId) async {
    emit(const BloodMarkerLoading());
    try {
      final marker = await _repository.fetchMarker(markerId);
      if (isClosed) return;

      if (marker == null) {
        emit(BloodMarkerFailure('No data available for "$markerId".'));
        return;
      }
      emit(BloodMarkerLoaded(marker: marker, expandedIndex: null));
    } catch (error) {
      emit(BloodMarkerFailure('Could not load marker data.\n$error'));
    }
  }

  void toggleFactor(int index) {
    final current = state;
    if (current is! BloodMarkerLoaded) return;
    emit(
      current.expandedIndex == index
          ? current.copyWith(collapse: true)
          : current.copyWith(expandedIndex: index),
    );
  }
}
