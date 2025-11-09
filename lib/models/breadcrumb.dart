import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class BreadCrumb {
  final String name;
  bool isActive;
  final String uuid;

  BreadCrumb({required this.name, required this.isActive})
    : uuid = const Uuid().v4();

  void activate() {
    isActive = true;
  }

  @override
  bool operator ==(covariant BreadCrumb other) =>
      isActive == other.isActive && name == other.name;

  @override
  // TODO: implement hashCode
  int get hashCode => uuid.hashCode;

  String get title => name + (isActive ? ' > ' : '');
}
