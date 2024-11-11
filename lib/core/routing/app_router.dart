import 'package:go_router/go_router.dart';
import 'package:internet_apps/features/auth/presentation/screen/login_screen.dart';
import '../../features/auth/presentation/screen/sign_up_screen.dart';


class AppRouter {
  static const kLogin = '/login_screen';
  static const kSignUpScreen = '/sign_up_screen';

  static final router = GoRouter(
     /* initialLocation: (HiveService.Auth_Box!.get('token') != null)
          ? kHome
          : kLogin,*/
      initialLocation: kLogin,
      routes: [
        GoRoute(
          path: kLogin,
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: kSignUpScreen,
          builder: (context, state) => const SignUpScreen(),
        ),
      ]);
}
