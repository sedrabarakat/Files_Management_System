import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:internet_apps/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:internet_apps/features/auth/presentation/bloc/auth_event.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/asset_manager.dart';
import '../../../../core/utils/box_decoration_manager.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/utils/validator_manager.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';

class SignUpScreen extends StatelessWidget{
   SignUpScreen({super.key});

   var emailController=TextEditingController();
   var passwordController=TextEditingController();
   var firstNameController=TextEditingController();
   var lastNameController=TextEditingController();
   var phoneController=TextEditingController();
   var formKey= GlobalKey<FormState>();



  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc,AuthState>(
      listener: (context,state){},
      builder: (context,state){
        return Scaffold(
            body: Stack(
              children: [
                Image.asset(AssetManager.loginBackground,fit: BoxFit.cover,
                  width: 1440.w,height: 900.h,),
                Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: 200.h,horizontal: 100.w
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 30.w,vertical: 20.h),
                    height: 700.h,width: 400.w,
                    decoration: BoxDecorationManager.roundedBorder20(
                        color: ColorsManager.white
                    ),
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Sign Up",style: StyleManager.getBoldStyle(
                              color: ColorsManager.primary,
                              fontSize: 25.sp
                          ),),
                          SizedBox(height: 20.h,),
                          CustomTextFormField(
                            textFieldHintColor: ColorsManager.primary.withOpacity(.4),
                            controller: firstNameController,
                            hintText: "First Name",
                            validator: (value)=>ValidatorManager.instance.validateName(firstNameController.text),
                          ),
                          SizedBox(height: 20.h,),
                          CustomTextFormField(
                            textFieldHintColor: ColorsManager.primary.withOpacity(.4),
                            controller: lastNameController,
                            hintText: "Last Name",
                            validator: (value)=>ValidatorManager.instance.validateName(lastNameController.text),
                          ),
                          SizedBox(height: 20.h,),
                          CustomTextFormField(
                            textFieldHintColor: ColorsManager.primary.withOpacity(.4),
                            controller: emailController,
                            hintText: "Email",
                            validator: (value)=>ValidatorManager.instance.validateEmail(emailController.text),
                          ),
                          SizedBox(height: 20.h,),
                          CustomTextFormField(
                            textFieldHintColor: ColorsManager.primary.withOpacity(.4),
                            controller: phoneController,
                            hintText: "Phone Number",
                            validator: (value)=>ValidatorManager.instance.validateName(phoneController.text),
                          ),
                          SizedBox(height: 20.h,),
                          CustomTextFormField(
                            textFieldHintColor: ColorsManager.primary.withOpacity(.4),
                            controller: passwordController,
                            hintText: "Password",
                            validator: (value)=>ValidatorManager.instance.validatePassword(passwordController.text),
                            suffixIcon: true,
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 220.w,top: 30.h),
                            child: CustomElevatedButton(onPressed: (){

                              AuthBloc.get(context).add(
                                  SignupEvent(emailController.text,
                                      phoneController.text,
                                      passwordController.text, firstNameController.text, lastNameController.text, phoneController.text));
                            }, label: "sign up",),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              ],
            )
        );
      },
    );
  }
}