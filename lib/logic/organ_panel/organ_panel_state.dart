part of 'organ_panel_cubit.dart';

class OrganPanelState extends Equatable {
  const OrganPanelState({
    this.sections = const [],
    this.isOpen = false,
    this.expandedSectionId,
    this.selectedOrganId,
  });

  final List<PanelSection> sections;
  final bool isOpen;

  final String? expandedSectionId;
  final String? selectedOrganId;

  bool isExpanded(String sectionId) => expandedSectionId == sectionId;

  OrganPanelState copyWith({
    List<PanelSection>? sections,
    bool? isOpen,
    String? expandedSectionId,
    String? selectedOrganId,
    bool clearExpanded = false,
  }) => OrganPanelState(
    sections: sections ?? this.sections,
    isOpen: isOpen ?? this.isOpen,
    expandedSectionId: clearExpanded
        ? null
        : expandedSectionId ?? this.expandedSectionId,
    selectedOrganId: selectedOrganId ?? this.selectedOrganId,
  );

  @override
  List<Object?> get props => [
    sections,
    isOpen,
    expandedSectionId,
    selectedOrganId,
  ];
}
