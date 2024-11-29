import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/helpers/responsive_helper.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/routing/web_router.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/box_decoration_manager.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/utils/validator_manager.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';

Widget loginContainer({
  required BuildContext context,
  required GlobalKey<FormState> formKey,
}) {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  return Container(
    padding: EdgeInsets.symmetric(
        horizontal: DimensionsHelper.widthPercentage(context, 2)),

    height: (ResponsiveHelper.isMobile(context))?DimensionsHelper.heightPercentage(context, 60) :DimensionsHelper.heightPercentage(context, 60),

    width:  (ResponsiveHelper.isMobile(context))?DimensionsHelper.widthPercentage(context, 80) :
            (ResponsiveHelper.isTablet(context)) ? DimensionsHelper.widthPercentage(context, 50) :
            DimensionsHelper.widthPercentage(context, 30),
    decoration: BoxDecorationManager.roundedBorder20(color: ColorsManager.white),
    child: Form(
      key: formKey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: DimensionsHelper.heightPercentage(context, 10),
            ),
            Text(
              "welcome_back".tr(),
              style: StyleManager.mediumLobsterStyle(
                  context: context,
                  color: ColorsManager.primary,
                  fontSize: 4),
            ),
            SizedBox(
              height: DimensionsHelper.heightPercentage(context, 10),
            ),
            CustomTextFormField(
              textFieldHintColor: ColorsManager.primary.withOpacity(.4),
              controller: emailController,
              hintText: "email".tr(),
              validator: (value) =>
                  ValidatorManager.instance.validateEmail(emailController.text),
            ),
            SizedBox(height: DimensionsHelper.heightPercentage(context, 2)),
            CustomTextFormField(
              textFieldHintColor: ColorsManager.primary.withOpacity(.4),
              controller: passwordController,
              obscureText: true,
              hintText: "password".tr(),
              validator: (value) => ValidatorManager.instance
                  .validatePassword(passwordController.text),
              suffixIcon: true,
            ),
            Padding(
              padding: EdgeInsets.only(
                  left: ResponsiveHelper.isMobile(context)?DimensionsHelper.widthPercentage(context, 0):DimensionsHelper.widthPercentage(context, 15),
                  top: DimensionsHelper.heightPercentage(context, 5)),
              child: CustomElevatedButton(
                onPressed: () {

                  if (formKey.currentState!.validate()) {
                    AuthBloc.get(context).add(LoginEvent(
                        email: emailController.text,
                        password: passwordController.text));
                  }
                },
                label: "login".tr(),
              ),
            ),
            SizedBox(height: DimensionsHelper.heightPercentage(context, 3)),
            Text(
              "don't_have_an account?".tr(),
              style: StyleManager.regularPoppinsStyle(
                  context: context, color: ColorsManager.black),
            ),
            TextButton(
              onPressed: () {
                GoRouter.of(context).push(WebRouter.kSignUpScreen);
              },
              child: Text("${"sign_up_now".tr()} !",
                  style: StyleManager.regularPoppinsStyle(
                      context: context, color: ColorsManager.primary)),
            ),
            SizedBox(height: DimensionsHelper.heightPercentage(context, 2)),
          ],
        ),
      ),
    ),
  );
}
