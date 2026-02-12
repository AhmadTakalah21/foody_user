import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/features/app/material_app.dart';
import 'package:pn_fl_foody_user/features/app_manager/cubit/app_manager_cubit.dart';
import 'package:pn_fl_foody_user/features/auth/cubit/auth_cubit.dart';
import 'package:pn_fl_foody_user/features/cart/cubit/cart_cubit.dart';
import 'package:pn_fl_foody_user/features/home/cubit/home_cubit.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/global/localization/supported_locales.dart';

class App extends StatelessWidget {
  const App({super.key, required this.initialRoute});

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
         BlocProvider(
          create: (context) => get<AppManagerCubit>(),
        ),
        BlocProvider(
          create: (context) => get<AuthCubit>(),
        ),
        BlocProvider(
          create: (context) => get<CartCubit>(),
        ),
        BlocProvider(
          create: (context) => get<HomeCubit>(),
        ),
      ],
      child: EasyLocalization(
        supportedLocales: SupportedLocales.locales,
        path: SupportedLocales.path,
        fallbackLocale: SupportedLocales.arabic,
        startLocale: SupportedLocales.arabic,
        child: MaterialAppView(initialRoute: initialRoute),
      ),
    );
  }
}
