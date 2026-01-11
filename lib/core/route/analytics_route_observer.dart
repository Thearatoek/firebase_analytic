import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_analytic/core/analytics/analytic_service.dart';
import 'package:injectable/injectable.dart';

/// Custom route observer that tracks screen views
@injectable
class AnalyticsRouteObserver extends AutoRouterObserver {
  final IAnalyticsService analyticsService;

  AnalyticsRouteObserver(this.analyticsService);

  @override
  void didPush(Route route, Route? previousRoute) {
    super.didPush(route, previousRoute);
    _logScreenView(route);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);
    if (previousRoute != null) {
      _logScreenView(previousRoute);
    }
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (newRoute != null) {
      _logScreenView(newRoute);
    }
  }

  void _logScreenView(Route route) {
    final routeName = route.settings.name;
    if (routeName != null) {
      analyticsService.logScreenView(
        screenName: routeName,
        screenClass: route.runtimeType.toString(),
      );
    }
  }
}
