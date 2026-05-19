import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/home/home_page.dart';
import '../features/parent_gate/parent_gate_page.dart';
import '../features/player/player_page.dart';
import '../features/report/report_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      name: 'home',
      builder: (BuildContext context, GoRouterState state) => const HomePage(),
    ),
    GoRoute(
      path: '/player/:contentId',
      name: 'player',
      builder: (BuildContext context, GoRouterState state) =>
          PlayerPage(contentId: state.pathParameters['contentId'] ?? ''),
    ),
    GoRoute(
      path: '/parent-gate',
      name: 'parentGate',
      builder: (BuildContext context, GoRouterState state) =>
          const ParentGatePage(),
    ),
    GoRoute(
      path: '/report',
      name: 'report',
      builder: (BuildContext context, GoRouterState state) => const ReportPage(),
    ),
  ],
);
