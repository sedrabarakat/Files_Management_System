// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

import 'package:internet_apps/features/groups/domain/entities/group_respone.dart';

class GroupResponseModel extends GroupRespone {
  GroupResponseModel(
      {required super.id,
      required super.name,
      required super.description,
      required super.created_at});

  GroupRespone copyWith({
    int? id,
    String? name,
    String? description,
    String? created_at,
  }) {
    return GroupRespone(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      created_at: created_at ?? this.created_at,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'created_at': created_at,
    };
  }

  factory GroupResponseModel.fromMap(Map<String, dynamic> map) {
    return GroupResponseModel(
      id: map['id'] as int,
      name: map['name'] as String,
      description: map['description'] as String,
      created_at: map['created_at'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory GroupResponseModel.fromJson(String source) =>
      GroupResponseModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'GroupRespone(id: $id, name: $name, description: $description, created_at: $created_at)';
  }

  @override
  bool operator ==(covariant GroupRespone other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.description == description &&
        other.created_at == created_at;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        description.hashCode ^
        created_at.hashCode;
  }
}
