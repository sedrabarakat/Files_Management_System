import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/features/auth/presentation/bloc/auth_bloc.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/helpers/responsive_helper.dart';
import '../../../../core/routing/web_router.dart';
import '../../../../core/utils/asset_manager.dart';
import '../widget/signup_container.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is SuccessSignupState) {
          GoRouter.of(context).go(WebRouter.kHomeScreen);
        }
      },
      builder: (context, state) {
        return Scaffold(
            body: Stack(
          children: [
            Image.asset(
              AssetManager.loginBackground,
              fit: BoxFit.cover,
              width: DimensionsHelper.widthPercentage(context, 100),
              height: DimensionsHelper.heightPercentage(context, 100),
            ),
            Padding(
                padding: (ResponsiveHelper.isMobile(context))
                    ? EdgeInsets.only(
                        top: DimensionsHelper.heightPercentage(context, 10),
                        left: DimensionsHelper.widthPercentage(context, 10))
                    : EdgeInsets.symmetric(
                        vertical:
                            DimensionsHelper.heightPercentage(context, 20),
                        horizontal:
                            DimensionsHelper.widthPercentage(context, 12)),
                child: signupContainer(context: context, formKey: formKey)),
          ],
        ));
      },
    );
  }
}
