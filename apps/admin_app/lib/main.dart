import 'package:flutter/material.dart';

void main() {
  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Petrine Admin',
      theme: ThemeData(useMaterial3: true),
      home: const AdminHome(),
    );
  }
}

class AdminHome extends StatelessWidget {
  const AdminHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin')),
      body: ListView(
        children: const [
          _AdminTile(title: 'Stores'),
          _AdminTile(title: 'Users'),
          _AdminTile(title: 'Products'),
          _AdminTile(title: 'Pricing'),
          _AdminTile(title: 'Reports'),
          _AdminTile(title: 'Integrations'),
        ],
      ),
    );
  }
}

class _AdminTile extends StatelessWidget {
  final String title;

  const _AdminTile({required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.chevron_right),
      title: Text(title),
    );
  }
}
