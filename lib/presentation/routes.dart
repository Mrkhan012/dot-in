import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repositories/health_repository.dart';
import '../logic/blood_marker/blood_marker_cubit.dart';
import '../logic/organ_detail/organ_detail_cubit.dart';
import 'blood_marker/blood_marker_screen.dart';
import 'organ_detail/organ_detail_screen.dart';

abstract final class AppRoutes {
  static void openOrgan(BuildContext context, String organId) {
    final route = _route(
      (_) => BlocProvider(
        create: (context) =>
            OrganDetailCubit(context.read<HealthRepository>())..load(organId),
        child: const OrganDetailScreen(),
      ),
      name: 'organ/$organId',
    );

    final navigator = Navigator.of(context);
    if (ModalRoute.of(context)?.settings.name?.startsWith('organ/') ?? false) {
      navigator.pushReplacement(route);
    } else {
      navigator.push(route);
    }
  }

  static void openMarker(BuildContext context, String markerId) {
    Navigator.of(context).push(
      _route(
        (_) => BlocProvider(
          create: (context) =>
              BloodMarkerCubit(context.read<HealthRepository>())
                ..load(markerId),
          child: const BloodMarkerScreen(),
        ),
        name: 'marker/$markerId',
      ),
    );
  }

  static Route<void> _route(WidgetBuilder builder, {required String name}) =>
      PageRouteBuilder<void>(
        settings: RouteSettings(name: name),
        transitionDuration: const Duration(milliseconds: 380),
        reverseTransitionDuration: const Duration(milliseconds: 260),
        pageBuilder: (context, _, _) => builder(context),
        transitionsBuilder: (context, animation, _, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
            reverseCurve: Curves.easeIn,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween(
                begin: const Offset(0, 0.035),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      );
}
