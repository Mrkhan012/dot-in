import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/theme/app_theme.dart';
import '../data/repositories/health_repository.dart';
import '../logic/health_overview/health_overview_cubit.dart';
import '../logic/organ_panel/organ_panel_cubit.dart';
import 'overview/health_overview_screen.dart';

class HealthHubApp extends StatelessWidget {
  const HealthHubApp({super.key, this.repository});

  final HealthRepository? repository;

  @override
  Widget build(BuildContext context) => RepositoryProvider(
    create: (_) => repository ?? HealthRepository(),
    child: MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              OrganPanelCubit(context.read<HealthRepository>())..load(),
        ),
        BlocProvider(
          create: (context) =>
              HealthOverviewCubit(context.read<HealthRepository>())..load(),
        ),
      ],
      child: MaterialApp(
        title: 'Health Data Hub',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        scrollBehavior: const NoGlowBehavior(),
        home: const HealthOverviewScreen(),
      ),
    ),
  );
}
