import 'package:flutter/material.dart';

class TestPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("test page"),),
      body: Column(
        children: [
          Text("test page body")
        ],
      ),
    );
  }
}