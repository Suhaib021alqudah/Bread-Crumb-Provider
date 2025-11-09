import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:simpleprovider1/models/breadcrumb.dart';

class BreadCrumbWidget extends StatelessWidget {
  const BreadCrumbWidget({super.key, required this.breadCrumbs});

  final UnmodifiableListView<BreadCrumb> breadCrumbs;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: breadCrumbs.map((breadCrumb) {
        return Text(
          breadCrumb.title,
          style: TextStyle(
            color: breadCrumb.isActive ? Colors.blue : Colors.black,
          ),
        );
      }).toList(),
    );
  }
}
