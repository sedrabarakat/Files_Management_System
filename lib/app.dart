import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/domain/network/bloc/network_bloc.dart';
import 'core/locator/locator.dart';
import 'core/routing/web_router.dart';
import 'core/theme/web_theme.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(
              create: (context) => getIt<NetworkBloc>()..add(NetworkObserve())),
          BlocProvider(
            create: (context) => AuthBloc(getIt()),
          ),
        ],
        child: EasyLocalization(
          supportedLocales: const [Locale('en', 'US'), Locale('ar')],
          path: 'assets/i18n',
          fallbackLocale: const Locale('en', 'US'),
          startLocale: const Locale('ar'),
          saveLocale: false,
          useOnlyLangCode: false,
          child: ThemeProvider(
            initTheme: WebTheme.lightTheme,
            builder: (context, theme) {
              return MaterialApp.router(
                theme: theme,
                debugShowCheckedModeBanner: false,
                title: 'Internet App Project',
                routerConfig: WebRouter.router,
              );
            },
          ),
        ));
  }
}
