import 'dart:io';

import 'package:web_socket_channel/web_socket_channel.dart';

class WebsocketService {
  static const String url =
      'wss://stream.binance.com:9443/stream?streams=btcusdt@ticker/ethusdt@ticker/solusdt@ticker/usdcusdt@ticker';

      final channel = WebSocketChannel.connect(Uri.parse(url));

      Stream get stream => channel.stream;
      

      Future<void> connect()async{
        await channel.ready;
        print("websocket is ready");
      }

      // void listen(){
      //   channel.stream.listen(
      //     (message){
      //     print("websocket stream lisining: $message");
      //   },
      //   onDone: () {
      //     print("websocket on done");
      //   },onError: (error) {
      //     print("on websocket error: $error");
          
      //   },
      //   );
      // }

      void dispose(){
        channel.sink.close();
      }
}
