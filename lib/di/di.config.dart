// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:firebase_analytics/firebase_analytics.dart' as _i398;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../core/analytics/analytic_service.dart' as _i768;
import '../core/route/analytics_route_observer.dart' as _i833;
import '../core/route/app_router.dart' as _i937;
import 'di.dart' as _i913;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseInjectableModule = _$FirebaseInjectableModule();
    gh.lazySingleton<_i398.FirebaseAnalytics>(
      () => firebaseInjectableModule.firebaseAnalytics,
    );
    gh.lazySingleton<_i937.AppRouter>(() => _i937.AppRouter());
    gh.lazySingleton<_i768.IAnalyticsService>(
      () => _i768.FirebaseAnalyticsService(gh<_i398.FirebaseAnalytics>()),
    );
    gh.factory<_i833.AnalyticsRouteObserver>(
      () => _i833.AnalyticsRouteObserver(gh<_i768.IAnalyticsService>()),
    );
    return this;
  }
}

class _$FirebaseInjectableModule extends _i913.FirebaseInjectableModule {}
