import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpleprovider1/addnewcumbpage.dart';
import 'package:simpleprovider1/bradcrumbprovider.dart';
import 'package:simpleprovider1/homepage.dart';

void main() {
  runApp(const SimpleProvider1());
}

class SimpleProvider1 extends StatelessWidget {
  const SimpleProvider1({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BradCrumbProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const HomePage(),

        routes: {'/AddNewCrumbPage': (context) => AddNewCumberPage()},
      ),
    );
  }
}
