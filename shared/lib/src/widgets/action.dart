import 'package:shared/shared.dart';
import 'package:shared/src/protos/action.pb.dart' as proto;

enum SActionType { remote, setVar }

sealed class SAction {
  SActionType get type;

  const SAction();

  proto.Action toProto();

  static SAction fromProto(proto.Action action) {
    if (action.hasRemote()) {
      final remote = action.remote;
      return SActionRemote(remote.actionId, payload: remote.payload);
    } else if (action.hasSetVar()) {
      final setVar = action.setVar;
      final value = Value.fromProto(setVar.value);
      // Создаем Var на основе типа значения
      final targetVar = Var.fromId(setVar.targetVarId, setVar.value.type);

      // Создаем SActionSetVar с соответствующим типом на основе типа значения
      if (setVar.value.hasStringValue()) {
        return SActionSetVar<String>(
          targetVar as VarString,
          value as ValueString,
        );
      } else if (setVar.value.hasIntValue()) {
        return SActionSetVar<int>(targetVar as VarInt, value as ValueInt);
      } else {
        throw ArgumentError(
          'Cannot create SActionSetVar with UNSPECIFIED value type',
        );
      }
    } else {
      throw ArgumentError('Action must have one of action fields set');
    }
  }
}

/// Remote action
class SActionRemote extends SAction {
  @override
  SActionType get type => SActionType.remote;

  final String actionId;
  final String payload;

  const SActionRemote(this.actionId, {this.payload = ''});

  @override
  proto.Action toProto() {
    return proto.Action(
      remote: proto.RemoteAction(actionId: actionId, payload: payload),
    );
  }
}

class SActionSetVar<T> extends SAction {
  @override
  SActionType get type => SActionType.setVar;

  final Var<T> target;
  final Value<T> value;

  const SActionSetVar(this.target, this.value);

  @override
  proto.Action toProto() {
    return proto.Action(
      setVar: proto.SetVarAction(
        targetVarId: target.id,
        value: value.toProto(),
      ),
    );
  }
}
