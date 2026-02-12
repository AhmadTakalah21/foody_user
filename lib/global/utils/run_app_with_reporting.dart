import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/features/app/app.dart';
import 'package:pn_fl_foody_user/global/blocs/observer/user_app_bloc_observer.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/global/utils/utils.dart';

import '../services/notification_service/notification_config.dart';

Future<void> runAppWithReporting() async {
  await runZonedGuarded(
        () async {
      WidgetsFlutterBinding.ensureInitialized();

      await Firebase.initializeApp();

      await EasyLocalization.ensureInitialized();
      await configureDependencies();

      await get<NotaficationsService>().initialize();

      final initialRoute = await Utils.determineInitialRoute();
      final app = App(initialRoute: initialRoute);

      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);

      Bloc.observer = AppBlocObserver();
      runApp(app);
    },
        (error, stackTrace) {
      debugPrint('runAppWithReporting error: $error');
      debugPrint('runAppWithReporting stackTrace: $stackTrace');
    },
  );
}


