import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpleprovider1/Controllers/bradcrumbprovider.dart';
import 'package:simpleprovider1/models/breadcrumb.dart';

class AddNewCumberPage extends StatefulWidget {
  const AddNewCumberPage({super.key});

  @override
  State<AddNewCumberPage> createState() => _AddNewCumberPageState();
}

class _AddNewCumberPageState extends State<AddNewCumberPage> {
  late final TextEditingController _controller;
  @override
  void initState() {
    _controller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Add New  Bread Crumb ",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        backgroundColor: Colors.amber.shade900,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hint: const Text('Add New Bread Cumber ...'),
              ),
            ),
            TextButton(
              onPressed: () {
                final text = _controller.text;
                if (text.isNotEmpty) {
                  final breadCrumb = BreadCrumb(name: text, isActive: false);
                  context.read<BradCrumbProvider>().add(breadCrumb);
                  Navigator.of(context).pop();
                }
              },
              child: const Text(
                'Add',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
