import 'package:dalel_app/core/function/delay_navigation.dart';
import 'package:supabase_auth_ui/supabase_auth_ui.dart';

import '../database/chache_helper.dart';

import 'package:flutter/widgets.dart';

void checkUserStateChange(BuildContext context) async {
  Supabase.instance.client.auth.onAuthStateChange.listen((AuthState data) {
    final event = data.event;
    final session = data.session;

    if (event == AuthChangeEvent.signedIn) {
      delayNavigation(context, '/home');
      CacheHelper().saveData(key: 'user_session', value: session!.accessToken);
    } else if (event == AuthChangeEvent.signedOut) {
      delayNavigation(context, '/signUp');
      CacheHelper().removeData(key: 'user_session');
    }
  });
}
