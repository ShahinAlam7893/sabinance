import 'dart:async';
import 'dart:convert';

import 'package:sabinance/service/websocket_service.dart';

class WebsocketRepository {
  final WebsocketService websocketService;
  WebsocketRepository({required this.websocketService});

StreamSubscription? subscription;

void listenData(){
  subscription = websocketService.stream.listen(
    (message){
      final decodedData = jsonDecode(message);
      //full data response
      final data = decodedData['data'];
      //coin type, bitcoin nki onno kicu kono coin
      final symbol = data['s'];
      //coin er last price
      final price = data['c'];
      //price er change price
      final change = data['p'];
      // koto percent price change holo
      final changePercentage =data['P'];

      print('Symbol: $symbol');
        print('Price: $price');
        print('Change: $change');
        print('Change Percentage: $changePercentage');
    },
    onDone: () {
      print("listing on done");
    },
    onError: (error) {
      print("lisnting error on $error");
      
    },
  );
}

void dispose(){
  subscription?.cancel();
}
  
}