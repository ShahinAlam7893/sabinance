import 'package:flutter/material.dart';

class TestPage extends StatefulWidget {
  const TestPage({super.key});

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  

  @override
  void initState() {
    super.initState();
    print('test page initState');
  }

  @override
  void dispose() {
    print('test page dispose');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Test Page')),
      body: const Center(
        child: Text('Test Page Body'),
      ),
    );
  }
}