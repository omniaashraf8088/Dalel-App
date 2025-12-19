import 'package:dalel_app/app/dalel_app.dart';
import 'package:dalel_app/core/api/chache_helper.dart';
import 'package:dalel_app/core/function/check_user_sate_change.dart';
import 'package:dalel_app/core/services/bloc_observer.dart';
import 'package:dalel_app/core/services/service_locator.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_auth_ui/supabase_auth_ui.dart';

final sl = GetIt.instance;

void setupLocator() {
  sl.registerLazySingleton<CacheHelper>(() => CacheHelper());
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  CacheHelper().init();
  await Supabase.initialize(
    url: 'https://xyzcompany.supabase.co',
    anonKey: 'publishable-or-anon-key',
  );
  setupServiceLocator();
  setupLocator();

  await getIt<CacheHelper>().init();

  runApp(
    Builder(
      builder: (context) {
        checkUserStateChange(context);
        return DalelApp();
      },
    ),
  );
}
