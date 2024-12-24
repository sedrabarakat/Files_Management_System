

// ignore_for_file: non_constant_identifier_names

class Group {
  final int id;
  final String name;
  final String description;
  final String created_at;
  final String role;
  Group({
    required this.id,
    required this.name,
    required this.description,
    required this.created_at,
    required this.role,
  });


  static Map<int,String> getGroupsNames({
    required List<Group>groups
}){
    Map<int,String>GroupsName={};
    for(int i=0;i<groups.length;i++){
      GroupsName[groups[i].id]=groups[i].name;
    }
    return GroupsName;
  }



}