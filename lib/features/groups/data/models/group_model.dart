// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

import 'package:internet_apps/features/groups/domain/entities/group.dart';

class GroupModel extends Group {
  GroupModel(
      {required super.id,
      required super.name,
      required super.description,
      required super.created_at,
      required super.role});

  Group copyWith({
    int? id,
    String? name,
    String? description,
    String? created_at,
    String? role,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      created_at: created_at ?? this.created_at,
      role: role ?? this.role,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'created_at': created_at,
      'role': role,
    };
  }

  factory GroupModel.fromMap(Map<String, dynamic> map) {
    return GroupModel(
      id: map['id'] as int,
      name: map['name'] as String,
      description: map['description'] as String,
      created_at: map['created_at'] as String,
      role: map['pivot']['role'] ?? "member",
    );
  }

  String toJson() => json.encode(toMap());

  factory GroupModel.fromJson(String source) =>
      GroupModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Group(id: $id, name: $name, description: $description, created_at: $created_at, role: $role)';
  }

  @override
  bool operator ==(covariant Group other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.description == description &&
        other.created_at == created_at &&
        other.role == role;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        description.hashCode ^
        created_at.hashCode ^
        role.hashCode;
  }
}
