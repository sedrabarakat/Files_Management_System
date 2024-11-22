import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/features/auth/presentation/screen/login_screen.dart';
import 'package:internet_apps/features/groupes/presentation/screen/group_list_screen.dart';
import 'package:internet_apps/features/home/presentation/screen/home_screen.dart';
import '../../features/auth/presentation/screen/sign_up_screen.dart';
import '../../features/base_layout/presentation/screen/base_layout.dart';
import '../../features/files/presentation/screen/files_list_screen.dart';

class WebRouter {
  static const kLogin = '/login_screen';
  static const kSignUpScreen = '/sign_up_screen';
  static const kBaseLayoutScreen = '/base_layout';
  static const kHomeScreen='/home_screen';
  static const kGroupListScreen='/Groups';
  static const kFilesListScreen='/Files';

  static final router = GoRouter(
      /* initialLocation: (HiveService.Auth_Box!.get('token') != null)
          ? kHome
          : kLogin,*/
      initialLocation: kHomeScreen,
      routes: [
        GoRoute(
          path: kLogin,
          builder: (context, state) => LoginScreen(),
        ),
        GoRoute(
          path: kSignUpScreen,
          builder: (context, state) => SignUpScreen(),
        ),
        StatefulShellRoute.indexedStack(
            builder: (BuildContext context, GoRouterState state,
                StatefulNavigationShell navigationShell) {
              return BaseLayout(
                navigationShell: navigationShell,
              );
            },
            branches: [
              StatefulShellBranch(
                          routes: [
                            GoRoute(
                              path: kHomeScreen,
                              name: kHomeScreen,
                              builder: (context, state) {
                                return const HomeScreen();
                              },
                            ),
                          ],
                        ),
              StatefulShellBranch(
                  routes: [
                GoRoute(
                  path: kGroupListScreen,
                  name: kGroupListScreen,
                  builder: (context, state) {
                    return const GroupListScreen();
                  },
                  routes: [
                    GoRoute(
                    path: kFilesListScreen,
                    name: kFilesListScreen,
                    builder: (context,state){
                      return const FilesListScreen();
                    }
                    )
                  ]
                ),
              ])
            ])
      ]);
}
