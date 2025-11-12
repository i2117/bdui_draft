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

import 'package:protobuf/protobuf.dart' as $pb;

/// Тип значения, соответствующий дженерику T в Dart
class ValueType extends $pb.ProtobufEnum {
  static const ValueType VALUE_TYPE_UNSPECIFIED =
      ValueType._(0, _omitEnumNames ? '' : 'VALUE_TYPE_UNSPECIFIED');
  static const ValueType VALUE_TYPE_STRING =
      ValueType._(1, _omitEnumNames ? '' : 'VALUE_TYPE_STRING');
  static const ValueType VALUE_TYPE_INT =
      ValueType._(2, _omitEnumNames ? '' : 'VALUE_TYPE_INT');

  static const $core.List<ValueType> values = <ValueType>[
    VALUE_TYPE_UNSPECIFIED,
    VALUE_TYPE_STRING,
    VALUE_TYPE_INT,
  ];

  static final $core.List<ValueType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ValueType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ValueType._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
