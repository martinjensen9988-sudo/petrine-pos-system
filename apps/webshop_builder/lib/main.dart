import 'package:flutter/material.dart';

void main() {
  runApp(const WebshopBuilderApp());
}

class WebshopBuilderApp extends StatelessWidget {
  const WebshopBuilderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Petrine Builder',
      theme: ThemeData(useMaterial3: true),
      home: const BuilderHome(),
    );
  }
}

class BuilderHome extends StatelessWidget {
  const BuilderHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Webshop Builder')),
      body: Row(
        children: const [
          _SidePanel(title: 'Blocks'),
          Expanded(child: _CanvasArea()),
          _SidePanel(title: 'Properties'),
        ],
      ),
    );
  }
}

class _SidePanel extends StatelessWidget {
  final String title;

  const _SidePanel({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: Colors.grey.shade200,
      child: Center(child: Text(title)),
    );
  }
}

class _CanvasArea extends StatelessWidget {
  const _CanvasArea();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: const Center(child: Text('Canvas')),
    );
  }
}
