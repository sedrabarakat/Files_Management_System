import 'package:flutter/material.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/custom_button.dart';

void addMember(BuildContext context) {
  showDialog(
      context: context,
      builder: (context) {
        List<bool> selectedItems = List.generate(10, (index) => false);
        return AlertDialog(
          title: const Text('Add Members'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text('Members'),
                  ],
                ),
              ),
              SizedBox(
                height: 40,
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: ColorsManager.gray.withOpacity(0.2),
                    hintText: 'sreach_member',
                    hintStyle: const TextStyle(fontSize: 14),
                    enabledBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        borderSide: BorderSide(color: Colors.transparent)),
                    focusedBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        borderSide: BorderSide(color: Colors.transparent)),
                  ),
                ),
              ),
              Expanded(
                child: SizedBox(
                  width: 300,
                  height: 100,
                  child: ListView.builder(
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return StatefulBuilder(builder: (context, setState) {
                          return ListTile(
                            title: Text('member $index'),
                            trailing: selectedItems[index]
                                ? const Icon(Icons.check_box_rounded)
                                : const Icon(Icons.crop_square_rounded),
                            onTap: () {
                              setState(() {
                                selectedItems[index] = !selectedItems[index];
                              });
                            },
                          );
                        });
                      }),
                ),
              ),
            ],
          ),
          actions: [
            CustomButton(
              width: 300,
              height: 50,
              onPress: () {},
              title: 'add members',
            )
          ],
        );
      });
}
