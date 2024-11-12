import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/domain/network/bloc/network_bloc.dart';
import 'core/locator/locator.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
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
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home:ScreenUtilInit(
            designSize: const Size(1440, 900),
            minTextAdapt: true,
            splitScreenMode: true,
            child: Builder(
              builder: (context) {
                return MaterialApp.router(
                  theme: getApplicationTheme(),
                  debugShowCheckedModeBanner: false,
                  title: 'Main Project',
                  routerConfig: AppRouter.router,
                );
              },
            ))
      ),
    );
  }
}