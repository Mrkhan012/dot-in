part of 'blood_marker_cubit.dart';

sealed class BloodMarkerState extends Equatable {
  const BloodMarkerState();

  @override
  List<Object?> get props => const [];
}

final class BloodMarkerLoading extends BloodMarkerState {
  const BloodMarkerLoading();
}

final class BloodMarkerFailure extends BloodMarkerState {
  const BloodMarkerFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class BloodMarkerLoaded extends BloodMarkerState {
  const BloodMarkerLoaded({required this.marker, required this.expandedIndex});

  final BloodMarker marker;

  final int? expandedIndex;

  BloodMarkerLoaded copyWith({int? expandedIndex, bool collapse = false}) =>
      BloodMarkerLoaded(
        marker: marker,
        expandedIndex: collapse ? null : expandedIndex ?? this.expandedIndex,
      );

  @override
  List<Object?> get props => [marker, expandedIndex];
}
