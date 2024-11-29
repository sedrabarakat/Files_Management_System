import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/helpers/responsive_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/box_decoration_manager.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/utils/validator_manager.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';

Widget signupContainer({
  required BuildContext context,
  required GlobalKey<FormState> formKey,
}) {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var firstNameController = TextEditingController();
  var lastNameController = TextEditingController();
  var phoneController = TextEditingController();

  return Container(
    padding: EdgeInsets.symmetric(
        horizontal: DimensionsHelper.widthPercentage(context, 2)),
    height: (ResponsiveHelper.isMobile(context))
        ? DimensionsHelper.heightPercentage(context, 80)
        : DimensionsHelper.heightPercentage(context, 70),
    width: (ResponsiveHelper.isMobile(context))
        ? DimensionsHelper.widthPercentage(context, 80)
        : (ResponsiveHelper.isTablet(context))
            ? DimensionsHelper.widthPercentage(context, 50)
            : DimensionsHelper.widthPercentage(context, 29),
    decoration:
        BoxDecorationManager.roundedBorder20(color: ColorsManager.white),
    child: Form(
      key: formKey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: DimensionsHelper.heightPercentage(context, 5),
            ),
            Text(
              "sign_in".tr(),
              style: StyleManager.mediumLobsterStyle(
                  context: context, color: ColorsManager.primary),
            ),
            SizedBox(
              height: DimensionsHelper.heightPercentage(context, 3),
            ),
            CustomTextFormField(
              textFieldHintColor: ColorsManager.primary.withOpacity(.4),
              controller: firstNameController,
              hintText: "first_name".tr(),
              validator: (value) => ValidatorManager.instance
                  .validateName(firstNameController.text),
            ),
            SizedBox(height: DimensionsHelper.heightPercentage(context, 2)),
            CustomTextFormField(
              textFieldHintColor: ColorsManager.primary.withOpacity(.4),
              controller: lastNameController,
              hintText: "last_name".tr(),
              validator: (value) => ValidatorManager.instance
                  .validateName(lastNameController.text),
            ),
            SizedBox(height: DimensionsHelper.heightPercentage(context, 2)),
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
              controller: phoneController,
              hintText: "phone_number".tr(),
              validator: (value) =>
                  ValidatorManager.instance.validateName(phoneController.text),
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
                left: DimensionsHelper.widthPercentage(context, 15),
                top: DimensionsHelper.heightPercentage(context, 3),
              ),
              child: CustomElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    AuthBloc.get(context).add(SignupEvent(
                        emailController.text,
                        phoneController.text,
                        passwordController.text,
                        firstNameController.text,
                        lastNameController.text,
                        phoneController.text));
                  }
                },
                label: "sign_up".tr(),
              ),
            ),
            SizedBox(height: DimensionsHelper.heightPercentage(context, 2)),
          ],
        ),
      ),
    ),
  );
}
