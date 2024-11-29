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
    return IconButton(
      tooltip: 'create group',
      onPressed: () {
        showDialog(
            context: context,
            builder: (dialogContext) {
              return BlocProvider.value(
                value: BlocProvider.of<GroupBloc>(context),
                child: SizedBox(
                  width: 200,
                  child: AlertDialog(
                    title: const Text('Create Group'),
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
                                hintText: 'Enter group Name',
                                validator: (value) => ValidatorManager.instance
                                    .validateName(name.text),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              CustomTextFormField(
                                controller: description,
                                hintText: 'Enter Group Decribtion',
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
                            'Group created successfully',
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
                            title: 'Create Group',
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
        color: ColorsManager.primary,
      ),
    );
  }
}
