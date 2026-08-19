part of 'organ_detail_cubit.dart';

sealed class OrganDetailState extends Equatable {
  const OrganDetailState();

  @override
  List<Object?> get props => const [];
}

final class OrganDetailLoading extends OrganDetailState {
  const OrganDetailLoading();
}

final class OrganDetailFailure extends OrganDetailState {
  const OrganDetailFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class OrganDetailLoaded extends OrganDetailState {
  const OrganDetailLoaded({
    required this.organ,
    required this.detail,
    required this.conditionIndex,
    this.markerIds = const {},
  });

  final Organ organ;
  final OrganDetail detail;

  final Map<String, String> markerIds;

  final int conditionIndex;

  OrganCondition get condition => detail.conditions[conditionIndex];

  bool get hasMultipleConditions => detail.conditions.length > 1;

  String? markerIdFor(String label) => markerIds[label];

  OrganDetailLoaded copyWith({int? conditionIndex}) => OrganDetailLoaded(
    organ: organ,
    detail: detail,
    conditionIndex: conditionIndex ?? this.conditionIndex,
    markerIds: markerIds,
  );

  @override
  List<Object?> get props => [organ, detail, conditionIndex, markerIds];
}
