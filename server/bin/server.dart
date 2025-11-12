import 'dart:io';

import 'package:grpc/grpc.dart';
import 'package:server/action_handler/food_order_handler.dart';
import 'package:server/action_handler/travel_booking_handler.dart';
import 'package:shared/shared.dart';

class BduiService extends BduiServiceBase {
  @override
  Future<Widget> performAction(ServiceCall call, RemoteAction request) async {
    //return (await foodOrderHandler(request)).toProto();
    return (await travelBookingHandler(request)).toProto();
  }
}

Future<void> main(List<String> args) async {
  final server = Server.create(
    services: [BduiService()],
    codecRegistry: CodecRegistry(codecs: const [GzipCodec(), IdentityCodec()]),
  );
  await server.serve(
    port: 50051,
    address: InternetAddress.anyIPv4,
    shared: true,
  );
  print('Server listening on port ${server.port}...');
}
