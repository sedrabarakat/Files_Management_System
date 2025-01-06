import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/validator_manager.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/showsnackBar.dart';

// ignore: must_be_immutable
class CreateIcon extends StatelessWidget {
  CreateIcon({super.key});

  TextEditingController name = TextEditingController();
  TextEditingController description = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return IconButton(
      tooltip: "create_group".tr(),
      onPressed: () {
        showDialog(
            context: context,
            builder: (dialogContext) {
              return BlocProvider.value(
                value: BlocProvider.of<GroupBloc>(context),
                child: SizedBox(
                  width: 200,
                  child: AlertDialog(
                    backgroundColor: isDarkMode
                        ? ColorsManager.primaryDark2
                        : ColorsManager.white,
                    title: Text("create_group".tr()),
                    content: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        child: Form(
                          key: formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CustomTextFormField(
                                controller: name,
                                hintText: "enter_group_name".tr(),
                                validator: (value) => ValidatorManager.instance
                                    .validateName(name.text),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              CustomTextFormField(
                                controller: description,
                                hintText: "enter_group_decribtion".tr(),
                                validator: (value) => ValidatorManager.instance
                                    .validateDescription(description.text),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    actions: [
                      BlocConsumer<GroupBloc, GroupState>(
                          listener: (context, state) {
                        if (state is SuccessCreateState) {
                          Navigator.pop(dialogContext);
                          name.clear();
                          description.clear();
                          showSnackBar(
                            context,
                            "success_Create".tr(),
                            Colors.green,
                          );
                          GroupBloc.get(context)
                              .add(GetAllGroupsEvent(userId: 1));
                        } else if (state is ErrorState) {
                          Navigator.pop(dialogContext);
                          name.clear();
                          description.clear();

                          showSnackBar(context, state.message, Colors.red);
                        }
                      }, builder: (context, state) {
                        if (state is LoadingState) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return Center(
                          child: CustomButton(
                            width: 300,
                            height: 50,
                            onPress: () {
                              if (formKey.currentState!.validate()) {
                                GroupBloc.get(context).add(CreateGroupEvent(
                                    name: name.text,
                                    description: description.text));
                              }
                            },
                            title: "create_group".tr(),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              );
            });
      },
      icon: const Icon(
        Icons.group_add_outlined,
      
      ),
    );
  }
}
