
import 'dart:convert';

import 'package:sabinance/features/home/data/stream_response_model.dart';
import 'package:sabinance/service/websocket_service.dart';

class WebsocketRepository {
  final WebsocketService websocketService;

  WebsocketRepository({
    required this.websocketService,
  });

  Future<void> connect() async {
    await websocketService.connect();
  }

//streaming and get data from websocket
Stream<StreamResponseModel> get websocketStreamData {
  return websocketService.stream.map((message) {
    final decodedData = jsonDecode(message);

    final data = decodedData['data'] as Map<String, dynamic>;

    return StreamResponseModel.fromJson(data);
  });
}


  // Dispose WebSocket connection
  void dispose() {
    websocketService.dispose();
  }
}
