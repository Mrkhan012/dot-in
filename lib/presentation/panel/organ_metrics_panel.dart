import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/health_data.dart';
import '../../logic/organ_panel/organ_panel_cubit.dart';

class OrganMetricsPanel extends StatelessWidget {
  const OrganMetricsPanel({
    super.key,
    required this.onOrganSelected,
    required this.onMarkerSelected,
  });

  final void Function(Organ organ) onOrganSelected;
  final void Function(String markerId) onMarkerSelected;

  static const Color _surface = Color(0xFF2B2B2D);
  static const Color _rowSelected = Color(0xFF3B3B3E);
  static const Color _sectionPill = Color(0xFF1F1F21);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OrganPanelCubit>();

    return BlocBuilder<OrganPanelCubit, OrganPanelState>(
      builder: (context, state) {
        if (state.sections.isEmpty) return const SizedBox.shrink();

        return IgnorePointer(
          ignoring: !state.isOpen,
          child: Stack(
            children: [
              _Scrim(visible: state.isOpen, onTap: cubit.dismiss),
              _Sheet(
                open: state.isOpen,
                child: _PanelBody(
                  state: state,
                  onOrganSelected: onOrganSelected,
                  onMarkerSelected: onMarkerSelected,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Scrim extends StatelessWidget {
  const _Scrim({required this.visible, required this.onTap});

  final bool visible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Positioned.fill(
    child: AnimatedOpacity(
      opacity: visible ? 1 : 0,
      duration: const Duration(milliseconds: 260),
      child: GestureDetector(
        onTap: onTap,
        child: ColoredBox(color: AppColors.black.withValues(alpha: 0.55)),
      ),
    ),
  );
}

class _Sheet extends StatelessWidget {
  const _Sheet({required this.open, required this.child});

  final bool open;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = (MediaQuery.sizeOf(context).width * 0.70).clamp(240.0, 330.0);

    return Positioned(
      top: 10.s(context),
      bottom: 10.s(context),
      left: 0,
      width: width,
      child: AnimatedSlide(
        offset: Offset(open ? 0 : -1.05, 0),
        duration: const Duration(milliseconds: 340),
        curve: open ? Curves.easeOutCubic : Curves.easeInCubic,
        child: Padding(
          padding: EdgeInsets.only(left: 8.s(context)),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28.s(context)),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.7),
                  blurRadius: 30,
                  offset: const Offset(6, 8),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _PanelBody extends StatelessWidget {
  const _PanelBody({
    required this.state,
    required this.onOrganSelected,
    required this.onMarkerSelected,
  });

  final OrganPanelState state;
  final void Function(Organ organ) onOrganSelected;
  final void Function(String markerId) onMarkerSelected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OrganPanelCubit>();
    final radius = BorderRadius.circular(28.s(context));

    return ClipRRect(
      borderRadius: radius,
      child: ColoredBox(
        color: OrganMetricsPanel._surface,
        child: ScrollConfiguration(
          behavior: const NoGlowBehavior(),
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(vertical: 22.s(context)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final section in state.sections)
                  _Section(
                    section: section,
                    expanded: state.isExpanded(section.id),
                    selectedOrganId: state.selectedOrganId,
                    onHeaderTap: () => cubit.toggleSection(section.id),
                    onOrganTap: onOrganSelected,
                    onMarkerTap: onMarkerSelected,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.section,
    required this.expanded,
    required this.selectedOrganId,
    required this.onHeaderTap,
    required this.onOrganTap,
    required this.onMarkerTap,
  });

  final PanelSection section;
  final bool expanded;
  final String? selectedOrganId;
  final VoidCallback onHeaderTap;
  final void Function(Organ organ) onOrganTap;
  final void Function(String markerId) onMarkerTap;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _SectionHeader(
        title: section.title,
        expanded: expanded,
        onTap: onHeaderTap,
      ),

      ClipRect(
        child: AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: expanded
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 10.s(context)),
                    for (final organ in section.organs)
                      _OrganRow(
                        organ: organ,
                        selected: organ.id == selectedOrganId,
                        onTap: () => onOrganTap(organ),
                      ),
                    for (final markerId in section.markerIds)
                      _MarkerRow(
                        markerId: markerId,
                        onTap: () => onMarkerTap(markerId),
                      ),
                    SizedBox(height: 8.s(context)),
                  ],
                )
              : const SizedBox(width: double.infinity),
        ),
      ),
    ],
  );
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.expanded,
    required this.onTap,
  });

  final String title;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14.s(context));

    return Padding(
      padding: EdgeInsets.fromLTRB(
        12.s(context),
        expanded ? 4.s(context) : 6.s(context),
        12.s(context),
        expanded ? 0 : 6.s(context),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 260),
            padding: EdgeInsets.symmetric(
              horizontal: 12.s(context),
              vertical: 13.s(context),
            ),
            decoration: BoxDecoration(
              borderRadius: radius,

              color: expanded
                  ? Colors.transparent
                  : OrganMetricsPanel._sectionPill,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: AppTypography.panelTitle.copyWith(
                      fontSize: AppTypography.panelTitle.fontSize!.s(context),
                    ),
                  ),
                ),
                _Chevron(expanded: expanded),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Chevron extends StatelessWidget {
  const _Chevron({required this.expanded});

  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final size = 22.0.s(context);

    return AnimatedRotation(
      turns: expanded ? 0 : 0.5,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.black.withValues(alpha: 0.55),
          border: Border.all(color: AppColors.green.withValues(alpha: 0.55)),
        ),
        child: Icon(
          Icons.keyboard_arrow_up_rounded,
          size: size * 0.72,
          color: AppColors.green,
        ),
      ),
    );
  }
}

class _OrganRow extends StatelessWidget {
  const _OrganRow({
    required this.organ,
    required this.selected,
    required this.onTap,
  });

  final Organ organ;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconSize = 38.0.s(context);

    final radius = BorderRadius.horizontal(
      left: Radius.circular(26.s(context)),
    );

    return Padding(
      padding: EdgeInsets.only(left: 14.s(context), bottom: 2.s(context)),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 260),
            padding: EdgeInsets.symmetric(
              horizontal: 10.s(context),
              vertical: 6.s(context),
            ),
            decoration: BoxDecoration(
              borderRadius: radius,
              color: selected
                  ? OrganMetricsPanel._rowSelected
                  : Colors.transparent,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: iconSize,
                  height: iconSize,
                  child: Image.asset(
                    organ.icon,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.medium,
                    errorBuilder: (context, _, _) => Icon(
                      Icons.blur_circular,
                      size: iconSize * 0.7,
                      color: organ.status.color,
                    ),
                  ),
                ),
                SizedBox(width: 12.s(context)),
                Expanded(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 260),
                    style: AppTypography.organLabel.copyWith(
                      fontSize: (selected ? 19.0 : 14.0).s(context),
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                    child: Text(organ.name),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MarkerRow extends StatelessWidget {
  const _MarkerRow({required this.markerId, required this.onTap});

  final String markerId;
  final VoidCallback onTap;

  String get _label => markerId
      .split('_')
      .map(
        (word) =>
            word.isEmpty ? word : word[0].toUpperCase() + word.substring(1),
      )
      .join(' ');

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.horizontal(
      left: Radius.circular(26.s(context)),
    );

    return Padding(
      padding: EdgeInsets.only(left: 14.s(context), bottom: 2.s(context)),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 12.s(context),
              vertical: 12.s(context),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.water_drop_outlined,
                  size: 20.s(context),
                  color: AppColors.cyan,
                ),
                SizedBox(width: 12.s(context)),
                Expanded(
                  child: Text(
                    _label,
                    style: AppTypography.organLabel.copyWith(
                      fontSize: AppTypography.organLabel.fontSize!.s(context),
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 18.s(context),
                  color: AppColors.textMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
