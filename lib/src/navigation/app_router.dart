import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../features/dashboard/presentation/dashboard_page.dart';
import '../features/food_scan/presentation/food_camera_flow.dart';
import '../features/history/presentation/history_page.dart';
import '../features/insights/presentation/insights_page.dart';
import '../features/recipes/presentation/recipes_page.dart';
import '../features/settings/presentation/settings_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: DashboardPage.routePath,
    routes: [
      GoRoute(
        path: DashboardPage.routePath,
        name: DashboardPage.routeName,
        builder: (context, state) => const DashboardPage(),
        routes: [
          GoRoute(
            path: FoodCameraFlow.routePath,
            name: FoodCameraFlow.routeName,
            builder: (context, state) => const FoodCameraFlow(),
          ),
          GoRoute(
            path: HistoryPage.routePath,
            name: HistoryPage.routeName,
            builder: (context, state) => const HistoryPage(),
          ),
          GoRoute(
            path: RecipesPage.routePath,
            name: RecipesPage.routeName,
            builder: (context, state) => const RecipesPage(),
          ),
          GoRoute(
            path: InsightsPage.routePath,
            name: InsightsPage.routeName,
            builder: (context, state) => const InsightsPage(),
          ),
          GoRoute(
            path: SettingsPage.routePath,
            name: SettingsPage.routeName,
            builder: (context, state) => const SettingsPage(),
          ),
        ],
      ),
    ],
  );
});
