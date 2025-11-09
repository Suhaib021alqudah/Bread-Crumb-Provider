import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpleprovider1/Controllers/bradcrumbprovider.dart';
import 'package:simpleprovider1/Widgets/readcrumbwidget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Home Page",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        backgroundColor: Colors.amber.shade900,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            Consumer<BradCrumbProvider>(
              builder: (context, value, child) {
                return BreadCrumbWidget(breadCrumbs: value.items);
              },
            ),
        
            const SizedBox(height: 20),
        
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/AddNewCrumbPage');
              },
              child: const Text(
                'Add New Crumb',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
        
            const SizedBox(height: 20),
        
            TextButton(
              onPressed: () {
                context.read<BradCrumbProvider>().reset();
              },
              child: const Text(
                'Reset',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
