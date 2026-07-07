import 'package:flutter/material.dart';

class ContactModel {
  final String id;
  final String name;
  final String phoneNumber;
  final IconData icon;
  final Color color;
  final bool isFavorite;

  const ContactModel({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.icon,
    required this.color,
    this.isFavorite = false,
  });

  ContactModel copyWith({
    String? id,
    String? name,
    String? phoneNumber,
    IconData? icon,
    Color? color,
    bool? isFavorite,
  }) {
    return ContactModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}