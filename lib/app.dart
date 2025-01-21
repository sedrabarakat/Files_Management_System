import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/data/data_sources/local.dart';
import 'core/domain/network/bloc/network_bloc.dart';
import 'core/locator/locator.dart';
import 'core/routing/web_router.dart';
import 'core/theme/web_theme.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/files/presentation/bloc/files_bloc/bloc.dart';
import 'features/groups/presentation/Bloc/group_bloc.dart';
import 'features/groups/presentation/Bloc/group_event.dart';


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
          BlocProvider(
              create: (context) => getIt<GroupBloc>()
                ..add((HiveService.userBox!.get('user')!.roleId == 2)
                    ? AdminGetGroupsEvent()
                    : GetAllGroupsEvent(
                        userId: HiveService.userBox!.get('user')!.id))),
          BlocProvider(
            create: (context) => FilesBloc(getIt()),
          )
        ],
        child: EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('ar')],
          path: 'assets/i18n',
          fallbackLocale: const Locale('en'),
          startLocale: const Locale('en'),
          saveLocale: true,
          useOnlyLangCode: false,
          child: ThemeProvider(
            initTheme: WebTheme.lightTheme(context),
            builder: (context, theme) {
              return  Builder(
              builder: (context){
                return MaterialApp.router(
                  builder:BotToastInit(),
                  locale: context.locale,
                  supportedLocales: context.supportedLocales,
                  localizationsDelegates: context.localizationDelegates,
                  theme: theme,
                  debugShowCheckedModeBanner: false,
                  title: 'Internet App Project',
                  routerConfig: WebRouter.router,
                );
              }
              );
            },
          ),
        ));
  }
}