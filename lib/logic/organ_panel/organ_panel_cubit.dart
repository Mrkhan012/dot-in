import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/health_data.dart';
import '../../data/repositories/health_repository.dart';

part 'organ_panel_state.dart';

class OrganPanelCubit extends Cubit<OrganPanelState> {
  OrganPanelCubit(this._repository) : super(const OrganPanelState());

  final HealthRepository _repository;

  Future<void> load() async {
    final sections = await _repository.fetchSections();
    if (isClosed) return;
    emit(
      state.copyWith(
        sections: sections,
        expandedSectionId: state.expandedSectionId ?? sections.first.id,
        selectedOrganId:
            state.selectedOrganId ?? sections.first.organs.first.id,
      ),
    );
  }

  void open() => emit(state.copyWith(isOpen: true));

  void dismiss() => emit(state.copyWith(isOpen: false));

  void toggle() => emit(state.copyWith(isOpen: !state.isOpen));

  void toggleSection(String sectionId) => emit(
    state.isExpanded(sectionId)
        ? state.copyWith(clearExpanded: true)
        : state.copyWith(expandedSectionId: sectionId),
  );

  void selectOrgan(String organId) =>
      emit(state.copyWith(selectedOrganId: organId, isOpen: false));
}
