import 'package:auto_route/auto_route.dart';
import 'package:flutter_analytic/presentation/home_screen.dart';
import 'package:flutter_analytic/presentation/login_screen.dart';
import 'package:flutter_analytic/presentation/main_screen.dart';
import 'package:flutter_analytic/presentation/profile_screen.dart';
import 'package:injectable/injectable.dart';

part 'app_router.gr.dart';

@LazySingleton()
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    // Option A: Using nested routes (for AutoTabsScaffold)
    AutoRoute(
      page: MainRoute.page,
      initial: true,
      children: [
        AutoRoute(page: HomeRoute.page, initial: true),
        AutoRoute(page: ProfileRoute.page),
        AutoRoute(page: LoginRoute.page),
      ],
    ),
  ];
}
