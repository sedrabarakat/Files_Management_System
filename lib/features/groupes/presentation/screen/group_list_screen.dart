import 'package:flutter/material.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/features/groupes/presentation/widgets/group_item.dart';

class GroupListScreen extends StatelessWidget {
  const GroupListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Groups",
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: ColorsManager.primary),
                        ),
                        Row(
                          children: [
                            PopupMenuButton<String>(
                              itemBuilder: (context) {
                                return [
                                  const PopupMenuItem<String>(
                                    child: Text('name'),
                                  ),
                                  const PopupMenuItem<String>(
                                    child: Text('lastes date'),
                                  )
                                ];
                              },
                              icon: const Icon(
                                Icons.sort,
                                color: ColorsManager.primary,
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            MaterialButton(
                              onPressed: () {},
                              textColor: ColorsManager.primary,
                              color: const Color.fromARGB(255, 224, 194, 228),
                              hoverColor:
                                  const Color.fromARGB(255, 175, 134, 180),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                              child: const Text('My Groups'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // SizedBox(width: 200,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      IconButton(
                        tooltip: 'create group',
                        onPressed: () {},
                        icon: const Icon(
                          Icons.group_outlined,
                          color: ColorsManager.primary,
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      IconButton(
                        tooltip: 'invite',
                        onPressed: () {},
                        icon: const Icon(
                          Icons.person_add_alt_1_outlined,
                          color: ColorsManager.primary,
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                    ],
                  )
                ],
              ),
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) {
                    return const Divider();
                  },
                  itemCount: 20,
                  itemBuilder: (context, index) {
                    return GroupItem();
                  },
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
