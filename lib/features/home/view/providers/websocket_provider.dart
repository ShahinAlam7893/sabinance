import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sabinance/core/helper/cache_helper.dart';
import 'package:sabinance/features/home/data/stream_response_model.dart';
import 'package:sabinance/features/home/repository/websocket_repository.dart';
import 'package:sabinance/service/websocket_service.dart';

//service provider for websocket
final websocketServiceProvider = Provider.autoDispose<WebsocketService>((ref){
  final service = WebsocketService();

  ref.onDispose((){
    service.dispose();
  });

  return service;
});

//repository provider for websockt
final websocketRepositoryProvider = Provider.autoDispose<WebsocketRepository>((ref){
  final service = ref.watch(websocketServiceProvider);
  return WebsocketRepository(websocketService: service);

});

final tickerCacheProvider = Provider.autoDispose<TickerCacheService>((ref) {
  return TickerCacheService();
});


class WebsocketNotifier extends Notifier<Map<String, StreamResponseModel>> {
  StreamSubscription? subscription;
  Timer? saveTime;

  @override
  Map<String,StreamResponseModel> build() {
    final service = ref.watch(websocketServiceProvider);
    final repository = ref.watch(websocketRepositoryProvider);
    final cache = ref.watch(tickerCacheProvider);

    _loadInitialCache(cache);

    _startListing(repository, service);

    saveTime = Timer.periodic(const Duration(seconds: 5), (_) {
      cache.saveTickers(state);
    });

    ref.onDispose((){
      print("subscription cancel calling");
      subscription?.cancel();
      cache.saveTickers(state);
      print("subscription cancel called");
    });

    return {};
  }

    Future<void> _loadInitialCache(TickerCacheService cache) async {
    final cachedData = await cache.loadTickers();
    // Only apply cache if live WebSocket data hasn't arrived yet
    if (state.isEmpty && cachedData.isNotEmpty) {
      state = cachedData;
    }
  }

//listing websocket and take data
  Future<void> _startListing(
    WebsocketRepository repository, WebsocketService service
  )async{
    try{
      await service.connect();

      subscription = repository.websocketStreamData.listen((data){
        final symbol = data.symbol;
        state = {
            ...state,
            symbol: data,
          };

          print("Websocket subscribed: $state");
        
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

//coin details get using notifierProvider from websocket
final coinProvider = NotifierProvider.autoDispose<WebsocketNotifier, Map<String, StreamResponseModel>>(WebsocketNotifier.new);
//according to symbol(coin name) provider is created for full access of the item
final tickerBySymbolProvider =
    Provider.autoDispose.family<StreamResponseModel?, String>((ref, symbol) {
  return ref.watch(
    coinProvider.select((state) => state[symbol]),
  );
});