import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/helpers/dimensions_helper.dart';
import 'package:internet_apps/core/helpers/responsive_helper.dart';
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
import '../widget/login_container.dart';

class LoginScreen extends StatelessWidget{
   LoginScreen({super.key});

   var formKey= GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc,AuthState>(
          listener: (context,state){
            if(state is SuccessLoginState){
              GoRouter.of(context).go(WebRouter.kHomeScreen);
            }
          },
          builder: (context,state){
            return Stack(
              children: [
                Image.asset(AssetManager.loginBackground,fit: BoxFit.cover,
                  width: DimensionsHelper.widthPercentage(context, 100)
                  ,height: DimensionsHelper.heightPercentage(context, 100)  ,),
                Padding(
                  padding: (ResponsiveHelper.isMobile(context))?
                      EdgeInsets.only(
                        top:   DimensionsHelper.heightPercentage(context, 20),
                        left:  DimensionsHelper.widthPercentage (context, 10)
                      )
                      :EdgeInsets.symmetric(
                      vertical: DimensionsHelper.heightPercentage(context, 20),
                      horizontal: DimensionsHelper.widthPercentage(context, 12)
                  ),
                  child: loginContainer(context:context, formKey: formKey)
                ),

              ],
            );
          },
          )
    );
  }
}