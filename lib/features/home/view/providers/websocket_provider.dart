import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sabinance/features/home/data/stream_response_model.dart';
import 'package:sabinance/features/home/repository/websocket_repository.dart';
import 'package:sabinance/service/websocket_service.dart';

final websocketServiceProvider = Provider<WebsocketService>((ref){
  final service = WebsocketService();

  ref.onDispose((){
    service.dispose();
  });

  return service;
});

final websocketRepositoryProvider = Provider<WebsocketRepository>((ref){
  final service = ref.watch(websocketServiceProvider);
  return WebsocketRepository(websocketService: service);

});


class WebsocketNotifier extends Notifier<Map<String, StreamResponseModel>> {
  StreamSubscription? subscription;

  @override
  Map<String,StreamResponseModel> build() {
    final service = ref.watch(websocketServiceProvider);
    final repository = ref.watch(websocketRepositoryProvider);

    _startListingin(repository, service);

    ref.onDispose((){
      subscription?.cancel();
    });

    return {};


  }

  Future<void> _startListingin(
    WebsocketRepository repository, WebsocketService service
  )async{
    try{
      await service.connect();

      subscription = repository.websocketStreamData.listen((message){
        final symbol = message.symbol;
        state = {
            ...state,
            symbol: message,
          };
        
      },onError: (error) {
        print("websocket stream error: $error");
        
      },onDone: () {
        print("websock connection done");
      },
      );
    }catch(e){
       print('WebSocket Connection Error: $e');
    }

  }

  

}

final coinProvider = NotifierProvider<WebsocketNotifier, Map<String, StreamResponseModel>>(WebsocketNotifier.new);

final tickerBySymbolProvider =
    Provider.family<StreamResponseModel?, String>((ref, symbol) {
  return ref.watch(
    coinProvider.select((state) => state[symbol]),
  );
});