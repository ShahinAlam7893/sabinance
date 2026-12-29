import 'package:flutter/material.dart';
import 'package:sabinance/routes/route.dart';
import 'package:sabinance/service/websocket_service.dart';

void main() async{
  final websocketService = WebsocketService();
  await websocketService.connect();
  websocketService.listen();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: router,
    );
  }
}
