import 'package:flutter/material.dart';
import 'package:internet_apps/features/auth/data/models/user_model.dart';

import 'add_member.dart';

// ignore: must_be_immutable
class UserListBuilder extends StatelessWidget {
   UserListBuilder({super.key,required this.users});

    List<UserModel> users;


          List<bool> selectedItems = List.generate(10, (index) => false);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        width: 300,
        height: 100,
        child: ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              return StatefulBuilder(builder: (context, setState) {
                return ListTile(
                  title: Text(
                      "${ users[index].firstName} ${ users[index].lastName}"),
                  trailing: selectedItems[index]
                      ? const Icon(Icons.check_box_rounded)
                      : const Icon(Icons.crop_square_rounded),
                  onTap: () {
                    setState(() {
                      selectedItems[index] = !selectedItems[index];
                      if (selectedItems[index]) {
                        usersIds.add( users[index].id);
                      } else {
                        usersIds.remove( users[index].id);
                      }
                    });
                  },
                );
              });
            }),
      ),
    );
  }
}
