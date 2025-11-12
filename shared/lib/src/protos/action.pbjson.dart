// This is a generated file - do not edit.
//
// Generated from action.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use actionDescriptor instead')
const Action$json = {
  '1': 'Action',
  '2': [
    {
      '1': 'remote',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.ui.RemoteAction',
      '9': 0,
      '10': 'remote'
    },
    {
      '1': 'set_var',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.ui.SetVarAction',
      '9': 0,
      '10': 'setVar'
    },
  ],
  '8': [
    {'1': 'action'},
  ],
};

/// Descriptor for `Action`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List actionDescriptor = $convert.base64Decode(
    'CgZBY3Rpb24SKgoGcmVtb3RlGAEgASgLMhAudWkuUmVtb3RlQWN0aW9uSABSBnJlbW90ZRIrCg'
    'dzZXRfdmFyGAIgASgLMhAudWkuU2V0VmFyQWN0aW9uSABSBnNldFZhckIICgZhY3Rpb24=');

@$core.Deprecated('Use remoteActionDescriptor instead')
const RemoteAction$json = {
  '1': 'RemoteAction',
  '2': [
    {'1': 'action_id', '3': 1, '4': 1, '5': 9, '10': 'actionId'},
    {'1': 'payload', '3': 2, '4': 1, '5': 9, '10': 'payload'},
  ],
};

/// Descriptor for `RemoteAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List remoteActionDescriptor = $convert.base64Decode(
    'CgxSZW1vdGVBY3Rpb24SGwoJYWN0aW9uX2lkGAEgASgJUghhY3Rpb25JZBIYCgdwYXlsb2FkGA'
    'IgASgJUgdwYXlsb2Fk');

@$core.Deprecated('Use setVarActionDescriptor instead')
const SetVarAction$json = {
  '1': 'SetVarAction',
  '2': [
    {'1': 'target_var_id', '3': 1, '4': 1, '5': 9, '10': 'targetVarId'},
    {'1': 'value', '3': 2, '4': 1, '5': 11, '6': '.ui.Value', '10': 'value'},
  ],
};

/// Descriptor for `SetVarAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setVarActionDescriptor = $convert.base64Decode(
    'CgxTZXRWYXJBY3Rpb24SIgoNdGFyZ2V0X3Zhcl9pZBgBIAEoCVILdGFyZ2V0VmFySWQSHwoFdm'
    'FsdWUYAiABKAsyCS51aS5WYWx1ZVIFdmFsdWU=');
