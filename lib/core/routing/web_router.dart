import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/features/auth/presentation/screen/login_screen.dart';
import 'package:internet_apps/features/groupes/presentation/screen/group_info_screen.dart';
import 'package:internet_apps/features/groupes/presentation/screen/group_list_screen.dart';
import 'package:internet_apps/features/home/presentation/screen/home_screen.dart';
import '../../features/auth/presentation/screen/sign_up_screen.dart';
import '../../features/base_layout/presentation/screen/base_layout.dart';

class WebRouter {
  static const kLogin = '/login_screen';
  static const kSignUpScreen = '/sign_up_screen';
  static const kBaseLayoutScreen = '/base_layout';
  static const kHomeScreen='/home_screen';
  static const kGroupListScreen='/group_list_screen';
    static const groupInfo = '/group_info_screen';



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
          GoRoute(
          path: groupInfo,
          builder: (context, state) => const GroupInfoScreen(),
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
              StatefulShellBranch(routes: [
                GoRoute(
                  path: kGroupListScreen,
                  name: kGroupListScreen,
                  builder: (context, state) {
                    return const GroupListScreen();
                  },
                ),
              ])
            ])
      ]);
}
