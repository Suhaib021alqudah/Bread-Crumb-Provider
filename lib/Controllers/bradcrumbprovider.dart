
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:simpleprovider1/models/breadcrumb.dart';

class BradCrumbProvider extends ChangeNotifier {
  final List<BreadCrumb> _items = [];
  UnmodifiableListView <BreadCrumb> get items =>UnmodifiableListView(_items);
  void add(BreadCrumb breadCrumb) {
    for (final item in _items) {
      item.activate();
    }
    _items.add(breadCrumb);
    notifyListeners();
  }

  void reset() {
    _items.clear();
    notifyListeners();
  }
}
