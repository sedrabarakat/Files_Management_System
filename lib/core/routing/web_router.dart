import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/features/auth/presentation/screen/login_screen.dart';
import 'package:internet_apps/features/home/presentation/screen/home_screen.dart';
import 'package:internet_apps/features/reports/presentation/screen/reports_list_screen.dart';
import '../../features/auth/presentation/screen/sign_up_screen.dart';
import '../../features/base_layout/presentation/screen/base_layout.dart';
import '../../features/files/presentation/screen/files_list_screen.dart';
import '../../features/groups/presentation/pages/group_list_screen.dart';
import '../data/data_sources/local.dart';

class WebRouter {
  static const kLogin = '/login_screen';
  static const kSignUpScreen = '/sign_up_screen';
  static const kBaseLayoutScreen = '/base_layout';
  static const kHomeScreen = '/home_screen';
  static const kGroupListScreen = '/Groups';
  static const kFilesListScreen = '/Files';
  static const kReportsListScreen = '/Reports';
  static const kgroupInfo = '/group_info_screen';

  static final router = GoRouter(
      initialLocation:
          (HiveService.authBox!.get('access_token') != null) ? kHomeScreen : kLogin,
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
                      return GroupListScreen();
                    },
                    routes: [
                      GoRoute(
                          path: kFilesListScreen,
                          name: kFilesListScreen,
                          builder: (context, state) {
                            return const FilesListScreen();
                          }),
                          //  GoRoute(
                          // path: kFilesListScreen,
                          // name: kFilesListScreen,
                          // builder: (context, state) {
                          //   return const GroupInfoScreen();
                          // }),

                    ]),
              ]),
              /*StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: kFilesListScreen,
                    name: kFilesListScreen,
                    builder: (context, state) {
                      return const FilesListScreen();
                    },
                  ),
                ],
              ),*/
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: kReportsListScreen,
                    name: kReportsListScreen,
                    builder: (context, state) {
                      return const ReportsListScreen();
                    },
                  ),
                ],
              ),
            ])
      ]);
}
