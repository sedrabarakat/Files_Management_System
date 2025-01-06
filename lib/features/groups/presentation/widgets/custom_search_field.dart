// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';

// ignore: must_be_immutable
class CustomSearchField extends StatelessWidget {
  String hintText;
  Function(String)? onChanged;
  CustomSearchField({
    required this.controller,
    required this.onChanged,
    super.key,
    required this.hintText,
  });

  GlobalKey<FormState> formKey = GlobalKey();
    TextEditingController controller ;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Form(
        key: formKey,
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
           // prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: ColorsManager.white,
            hintText: hintText,
            hintStyle: const TextStyle(fontSize: 14,color: ColorsManager.gray),
            enabledBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                borderSide: BorderSide(color: Colors.transparent)),
            focusedBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                borderSide: BorderSide(color: Colors.transparent)),
          ),
          onChanged: onChanged
        ),
      ),
    );
  }
}
