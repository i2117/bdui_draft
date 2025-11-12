import 'package:bloc/bloc.dart';
import 'package:grpc/grpc.dart';
import 'package:shared/shared.dart' as shared;
import 'package:shared/shared.dart' show SAction;

class BduiState {
  final bool isLoading;
  final shared.Widget? widget;
  final Map<String, dynamic> vars;

  const BduiState({
    required this.widget,
    required this.isLoading,
    required this.vars,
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
        codecRegistry: CodecRegistry(
          codecs: const [GzipCodec(), IdentityCodec()],
        ),
      ),
    );

    client = shared.BduiServiceClient(channel);

    final resp = await client.performAction(
      shared.RemoteAction(actionId: 'initial'),
    );
    emit(
      BduiState(widget: resp, isLoading: false, vars: _valuesFromWidget(resp)),
    );
  }

  Future<void> handleActions(List<SAction> actions) async {
    if (actions.isEmpty) return;

    for (final a in actions) {
      final action = a;
      if (action is shared.SActionRemote) {
        final remoteProto = action.toProto().remote;
        final resolvedPayload = _resolvePayload(
          remoteProto.payload,
          state.vars,
        );
        final request = shared.RemoteAction(
          actionId: remoteProto.actionId,
          payload: resolvedPayload,
        );

        emit(
          BduiState(widget: state.widget, isLoading: true, vars: state.vars),
        );

        final resp = await client.performAction(request);
        final updatedVars = {
          //...state.vars,
          ..._valuesFromWidget(resp),
          };
        emit(BduiState(widget: resp, isLoading: false, vars: updatedVars));
      } else if (action is shared.SActionSetVar) {
        final updatedVars =
            Map<String, dynamic>.from(state.vars)
              ..[action.target.id] = action.value.initialValue
              ..[action.value.id] = action.value.initialValue;

        emit(
          BduiState(
            widget: state.widget,
            isLoading: state.isLoading,
            vars: updatedVars,
          ),
        );
      }
    }
  }

  Map<String, dynamic> _valuesFromWidget(shared.Widget widget) {
    final map = <String, dynamic>{};
    for (final value in widget.values) {
      if (value.hasStringValue()) {
        map[value.id] = value.stringValue;
      } else if (value.hasIntValue()) {
        map[value.id] = value.intValue;
      }
    }
    return map;
  }

  String _resolvePayload(String payload, Map<String, dynamic> vars) {
    if (payload.isEmpty) return payload;

    final parts = payload.split(';');
    final resolved = <String>[];

    for (final part in parts) {
      if (part.isEmpty) continue;
      final separatorIndex = part.indexOf('=');
      if (separatorIndex == -1) {
        resolved.add(part);
        continue;
      }

      final key = part.substring(0, separatorIndex);
      final rawValue = part.substring(separatorIndex + 1);
      final replacement =
          vars.containsKey(rawValue) ? '${vars[rawValue]}' : rawValue;
      resolved.add('$key=$replacement');
    }

    return resolved.join(';');
  }
}
