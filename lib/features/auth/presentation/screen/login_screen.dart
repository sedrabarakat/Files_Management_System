import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/routing/web_router.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/box_decoration_manager.dart';
import 'package:internet_apps/core/utils/style_manager.dart';
import 'package:internet_apps/core/utils/validator_manager.dart';
import 'package:internet_apps/core/widgets/custom_elevated_button.dart';
import 'package:internet_apps/core/widgets/custom_text_form_field.dart';
import 'package:internet_apps/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:internet_apps/features/auth/presentation/bloc/auth_event.dart';
import '../../../../core/utils/asset_manager.dart';

// ignore: must_be_immutable
class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Stack(
          children: [
            Image.asset(
              AssetManager.loginBackground,
              fit: BoxFit.cover,
              width: 1440.w,
              height: 900.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 200.h, horizontal: 100.w),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                height: 800.h,
                width: 400.w,
                decoration: BoxDecorationManager.roundedBorder20(
                    color: ColorsManager.white),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Welcome Back",
                        style: StyleManager.getBoldStyle(
                            color: ColorsManager.primary, fontSize: 25.sp),
                      ),
                      SizedBox(
                        height: 30.h,
                      ),
                      CustomTextFormField(
                        textFieldHintColor:
                            ColorsManager.primary.withOpacity(.4),
                        controller: emailController,
                        hintText: "Email",
                        validator: (value) => ValidatorManager.instance
                            .validateEmail(emailController.text),
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      CustomTextFormField(
                        textFieldHintColor:
                            ColorsManager.primary.withOpacity(.4),
                        controller: passwordController,
                        hintText: "Password",
                        validator: (value) => ValidatorManager.instance
                            .validatePassword(passwordController.text),
                        suffixIcon: true,
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                            left: 220.w, top: 30.h, bottom: 40.h),
                        child: CustomElevatedButton(
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              AuthBloc.get(context).add(LoginEvent(
                                  email: emailController.text,
                                  password: passwordController.text));
                            }
                          },
                          label: "Login",
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don\'t Have an Account ?"),
                          TextButton(
                            onPressed: () {
                              GoRouter.of(context)
                                  .push(WebRouter.kSignUpScreen);
                            },
                            child: Text("Sign Up!"),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    ));
  }
}
