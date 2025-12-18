import 'package:my_car/features/main/presentation/views/events_view.dart';
import 'package:my_car/features/main/presentation/views/main_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_car/features/common/navigation/custom_transition_page.dart';
import 'package:my_car/features/common/navigation/routs_contact.dart';

sealed class AppRouts {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: '/main',
    routes: [
      GoRoute(
        name: RoutsContact.main,
        path: '/main',
        pageBuilder: (context, state) => customTransitionPage(
          context: context,
          state: state,
          child: const MainView(),
        ),
      ),
      GoRoute(
        name: RoutsContact.events,
        path: '/events',
        pageBuilder: (context, state) => customTransitionPage(
          context: context,
          state: state,
          child: const EventsView(),
        ),
      ),
    ],
  );
}
