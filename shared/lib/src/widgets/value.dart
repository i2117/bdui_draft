import 'package:fixnum/fixnum.dart';
import 'package:shared/src/protos/value.pb.dart' as proto;

abstract class Value<T> {
  final String id;
  final T initialValue;

  const Value({required this.id, required this.initialValue});

  /// Преобразует Value в protobuf Value
  proto.Value toProto();

  /// Создает Value из protobuf Value
  static Value fromProto(proto.Value protoValue) {
    if (protoValue.hasStringValue()) {
      return ValueString(
        id: protoValue.id,
        initialValue: protoValue.stringValue,
      );
    } else if (protoValue.hasIntValue()) {
      return ValueInt(
        id: protoValue.id,
        initialValue: protoValue.intValue.toInt(),
      );
    } else {
      throw ArgumentError('Value must have one of initialValue fields set');
    }
  }
}

/// Конкретная реализация Value для String
class ValueString extends Value<String> {
  const ValueString({required super.id, required super.initialValue});

  @override
  proto.Value toProto() {
    return proto.Value()
      ..id = id
      ..type = proto.ValueType.VALUE_TYPE_STRING
      ..stringValue = initialValue;
  }
}

/// Конкретная реализация Value для int
class ValueInt extends Value<int> {
  const ValueInt({required super.id, required super.initialValue});

  @override
  proto.Value toProto() {
    return proto.Value()
      ..id = id
      ..type = proto.ValueType.VALUE_TYPE_INT
      ..intValue = Int64(initialValue);
  }
}

abstract class Var<T> extends Value<T> {
  const Var({required super.id, required super.initialValue});

  /// Создает Var из id и типа (с дефолтным значением)
  static Var fromId(String id, proto.ValueType type) {
    if (type == proto.ValueType.VALUE_TYPE_STRING) {
      return VarString(id: id, initialValue: '');
    } else if (type == proto.ValueType.VALUE_TYPE_INT) {
      return VarInt(id: id, initialValue: 0);
    } else {
      throw ArgumentError('Cannot create Var with type: $type');
    }
  }

  /// Создает Var из protobuf Value
  static Var fromProto(proto.Value proto) {
    return fromId(proto.id, proto.type);
  }
}

class VarString extends Var<String> {
  const VarString({required super.id, required super.initialValue});

  @override
  proto.Value toProto() {
    return proto.Value()
      ..id = id
      ..type = proto.ValueType.VALUE_TYPE_STRING
      ..stringValue = initialValue;
  }
}

class VarInt extends Var<int> {
  const VarInt({required super.id, required super.initialValue});

  @override
  proto.Value toProto() {
    return proto.Value()
      ..id = id
      ..type = proto.ValueType.VALUE_TYPE_INT
      ..intValue = Int64(initialValue);
  }
}
