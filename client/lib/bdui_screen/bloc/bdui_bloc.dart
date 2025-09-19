import 'package:bloc/bloc.dart';
import 'package:client/widgets/widget.dart';
import 'package:shared/shared.dart' as shared;
import 'package:grpc/grpc.dart';

class BduiState {
  final bool isLoading;
  final shared.Widget? widget;

  const BduiState({
    required this.widget,
    required this.isLoading,
});
}

class BduiCubit extends Cubit<BduiState> {
  BduiCubit(super.initialState) {
    _init();
  }

  late final shared.BduiServiceClient client;

  Future<void> _init() async {
    final channel = ClientChannel(
      '10.0.2.2',
      port: 50051,
      options: ChannelOptions(
        credentials: ChannelCredentials.insecure(),
        codecRegistry: CodecRegistry(codecs: const [GzipCodec(), IdentityCodec()]),
      ),
    );

    client = shared.BduiServiceClient(channel);

    final resp = await client.performAction(shared.Action(actionId: '0'));
    emit(BduiState(widget: resp, isLoading: false));
  }

  Future<void> handleAction(Action action) async {
    emit(BduiState(widget: state.widget, isLoading: true));
    final resp = await client.performAction(shared.Action(actionId: action.actionId, payload: action.payload));
    emit(BduiState(widget: resp, isLoading: false));
  }
}