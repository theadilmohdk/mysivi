import 'package:flutter/material.dart';

class UserModel {
  final String id;
  final String name;
  final String status;
  final Color color;

  UserModel({
    required this.id,
    required this.name,
    this.status = 'Online',
    required this.color,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      status: json['status'] ?? 'Online',
      color: Color(json['color']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status,
      'color': color.value,
    };
  }
}