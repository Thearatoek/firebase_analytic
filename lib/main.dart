import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_analytic/core/firebase/default_option.dart';
import 'package:flutter_analytic/core/route/analytics_route_observer.dart';
import 'package:flutter_analytic/core/route/app_router.dart';
import 'package:flutter_analytic/di/di.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Then setup everything else
  await configureDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ❌ DON'T initialize Firebase here!

    final appRouter = getIt<AppRouter>();
    final analyticsObserver = getIt<AnalyticsRouteObserver>();

    return MaterialApp.router(
      title: 'Flutter Analytic Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerDelegate: appRouter.delegate(
        navigatorObservers: () => [analyticsObserver],
      ),
      routeInformationParser: appRouter.defaultRouteParser(),
    );
  }
}
