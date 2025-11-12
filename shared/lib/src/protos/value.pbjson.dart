// This is a generated file - do not edit.
//
// Generated from value.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use valueTypeDescriptor instead')
const ValueType$json = {
  '1': 'ValueType',
  '2': [
    {'1': 'VALUE_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'VALUE_TYPE_STRING', '2': 1},
    {'1': 'VALUE_TYPE_INT', '2': 2},
  ],
};

/// Descriptor for `ValueType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List valueTypeDescriptor = $convert.base64Decode(
    'CglWYWx1ZVR5cGUSGgoWVkFMVUVfVFlQRV9VTlNQRUNJRklFRBAAEhUKEVZBTFVFX1RZUEVfU1'
    'RSSU5HEAESEgoOVkFMVUVfVFlQRV9JTlQQAg==');

@$core.Deprecated('Use valueDescriptor instead')
const Value$json = {
  '1': 'Value',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'type', '3': 2, '4': 1, '5': 14, '6': '.ui.ValueType', '10': 'type'},
    {'1': 'string_value', '3': 10, '4': 1, '5': 9, '9': 0, '10': 'stringValue'},
    {'1': 'int_value', '3': 11, '4': 1, '5': 3, '9': 0, '10': 'intValue'},
  ],
  '8': [
    {'1': 'initial_value'},
  ],
};

/// Descriptor for `Value`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List valueDescriptor = $convert.base64Decode(
    'CgVWYWx1ZRIOCgJpZBgBIAEoCVICaWQSIQoEdHlwZRgCIAEoDjINLnVpLlZhbHVlVHlwZVIEdH'
    'lwZRIjCgxzdHJpbmdfdmFsdWUYCiABKAlIAFILc3RyaW5nVmFsdWUSHQoJaW50X3ZhbHVlGAsg'
    'ASgDSABSCGludFZhbHVlQg8KDWluaXRpYWxfdmFsdWU=');

@$core.Deprecated('Use varStringDescriptor instead')
const VarString$json = {
  '1': 'VarString',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'initial_value', '3': 2, '4': 1, '5': 9, '10': 'initialValue'},
  ],
};

/// Descriptor for `VarString`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List varStringDescriptor = $convert.base64Decode(
    'CglWYXJTdHJpbmcSDgoCaWQYASABKAlSAmlkEiMKDWluaXRpYWxfdmFsdWUYAiABKAlSDGluaX'
    'RpYWxWYWx1ZQ==');

@$core.Deprecated('Use varIntDescriptor instead')
const VarInt$json = {
  '1': 'VarInt',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'initial_value', '3': 2, '4': 1, '5': 3, '10': 'initialValue'},
  ],
};

/// Descriptor for `VarInt`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List varIntDescriptor = $convert.base64Decode(
    'CgZWYXJJbnQSDgoCaWQYASABKAlSAmlkEiMKDWluaXRpYWxfdmFsdWUYAiABKANSDGluaXRpYW'
    'xWYWx1ZQ==');
