// This is a generated file - do not edit.
//
// Generated from value.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'value.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'value.pbenum.dart';

enum Value_InitialValue { stringValue, intValue, notSet }

/// Базовая структура Value<T> из Dart:
///  - id
///  - type (соответствует T)
///  - initial_value (oneof для конкретных типов)
class Value extends $pb.GeneratedMessage {
  factory Value({
    $core.String? id,
    ValueType? type,
    $core.String? stringValue,
    $fixnum.Int64? intValue,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (type != null) result.type = type;
    if (stringValue != null) result.stringValue = stringValue;
    if (intValue != null) result.intValue = intValue;
    return result;
  }

  Value._();

  factory Value.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Value.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Value_InitialValue>
      _Value_InitialValueByTag = {
    10: Value_InitialValue.stringValue,
    11: Value_InitialValue.intValue,
    0: Value_InitialValue.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Value',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..oo(0, [10, 11])
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..e<ValueType>(2, _omitFieldNames ? '' : 'type', $pb.PbFieldType.OE,
        defaultOrMaker: ValueType.VALUE_TYPE_UNSPECIFIED,
        valueOf: ValueType.valueOf,
        enumValues: ValueType.values)
    ..aOS(10, _omitFieldNames ? '' : 'stringValue')
    ..aInt64(11, _omitFieldNames ? '' : 'intValue')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Value clone() => Value()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Value copyWith(void Function(Value) updates) =>
      super.copyWith((message) => updates(message as Value)) as Value;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Value create() => Value._();
  @$core.override
  Value createEmptyInstance() => create();
  static $pb.PbList<Value> createRepeated() => $pb.PbList<Value>();
  @$core.pragma('dart2js:noInline')
  static Value getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Value>(create);
  static Value? _defaultInstance;

  Value_InitialValue whichInitialValue() =>
      _Value_InitialValueByTag[$_whichOneof(0)]!;
  void clearInitialValue() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  ValueType get type => $_getN(1);
  @$pb.TagNumber(2)
  set type(ValueType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);

  @$pb.TagNumber(10)
  $core.String get stringValue => $_getSZ(2);
  @$pb.TagNumber(10)
  set stringValue($core.String value) => $_setString(2, value);
  @$pb.TagNumber(10)
  $core.bool hasStringValue() => $_has(2);
  @$pb.TagNumber(10)
  void clearStringValue() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get intValue => $_getI64(3);
  @$pb.TagNumber(11)
  set intValue($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(11)
  $core.bool hasIntValue() => $_has(3);
  @$pb.TagNumber(11)
  void clearIntValue() => $_clearField(11);
}

/// Var<T> расширяет Value<T> в Dart.
/// В protobuf нет наследования, поэтому определяем конкретные варианты.
class VarString extends $pb.GeneratedMessage {
  factory VarString({
    $core.String? id,
    $core.String? initialValue,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (initialValue != null) result.initialValue = initialValue;
    return result;
  }

  VarString._();

  factory VarString.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VarString.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VarString',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'initialValue')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VarString clone() => VarString()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VarString copyWith(void Function(VarString) updates) =>
      super.copyWith((message) => updates(message as VarString)) as VarString;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VarString create() => VarString._();
  @$core.override
  VarString createEmptyInstance() => create();
  static $pb.PbList<VarString> createRepeated() => $pb.PbList<VarString>();
  @$core.pragma('dart2js:noInline')
  static VarString getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VarString>(create);
  static VarString? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get initialValue => $_getSZ(1);
  @$pb.TagNumber(2)
  set initialValue($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasInitialValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearInitialValue() => $_clearField(2);
}

class VarInt extends $pb.GeneratedMessage {
  factory VarInt({
    $core.String? id,
    $fixnum.Int64? initialValue,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (initialValue != null) result.initialValue = initialValue;
    return result;
  }

  VarInt._();

  factory VarInt.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VarInt.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VarInt',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'initialValue')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VarInt clone() => VarInt()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VarInt copyWith(void Function(VarInt) updates) =>
      super.copyWith((message) => updates(message as VarInt)) as VarInt;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VarInt create() => VarInt._();
  @$core.override
  VarInt createEmptyInstance() => create();
  static $pb.PbList<VarInt> createRepeated() => $pb.PbList<VarInt>();
  @$core.pragma('dart2js:noInline')
  static VarInt getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VarInt>(create);
  static VarInt? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get initialValue => $_getI64(1);
  @$pb.TagNumber(2)
  set initialValue($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasInitialValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearInitialValue() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
