import 'package:ewire_store/core/service/allocation_service.dart';
import 'package:ewire_store/features/home/view/home_screen.dart';
import 'package:ewire_store/features/project/controller/bloc/project_bloc.dart';
import 'package:ewire_store/features/project/data/repo/project_repo.dart';
import 'package:ewire_store/features/project/model/project.dart';
import 'package:ewire_store/features/project/view/project_details_screen.dart';
import 'package:ewire_store/features/resources/controller/bloc/resource_bloc.dart';
import 'package:ewire_store/features/resources/data/resources_repo.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce/hive_ce.dart';
import '../core/enum/box_types.dart';

import '../features/splash/splash_screen.dart';
import 'page_transition.dart';

final Box<dynamic> settings = Hive.box(BoxType.settings.name);

final GoRouter router = GoRouter(
  initialLocation: "/",
  observers: [HeroController()],
  redirect: (BuildContext context, GoRouterState state) {
    return null;
  },
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      name: 'splash-screen',
      builder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),

    GoRoute(
      path: '/home',
      name: 'home-screen',
      pageBuilder: (BuildContext context, GoRouterState state) {
        return FadeTransitionPage(
          page: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => ProjectBloc(projectRepo: ProjectRepo()),
              ),
              BlocProvider(
                create: (context) => ResourceBloc(
                  repo: ResourceRepo(),
                  allocationService: AllocationService(),
                ),
              ),
            ],
            child: HomeScreen(),
          ),
        );
      },
    ),

    GoRoute(
      path: '/project-details',
      name: 'project-details-screen',
      pageBuilder: (BuildContext context, GoRouterState state) {
        final project = state.extra as Project;
        return SlideTransitionPage(
          page: BlocProvider(
            create: (context) => ResourceBloc(
              repo: ResourceRepo(),
              allocationService: AllocationService(),
            ),

            child: ProjectDetailsScreen(project: project),
          ),
          beginOffset: const Offset(0.0, 1.0),
        );
      },
    ),
  ],
);
