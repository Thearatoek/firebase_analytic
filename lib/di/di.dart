import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_analytic/di/di.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependencies() async {
  getIt.init();
}

@module
abstract class FirebaseInjectableModule {
  // ✅ Just get the instance, don't initialize
  @lazySingleton
  FirebaseAnalytics get firebaseAnalytics => FirebaseAnalytics.instance;
}
