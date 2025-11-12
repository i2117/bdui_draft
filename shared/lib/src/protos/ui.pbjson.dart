// This is a generated file - do not edit.
//
// Generated from ui.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use borderStyleDescriptor instead')
const BorderStyle$json = {
  '1': 'BorderStyle',
  '2': [
    {'1': 'BORDER_STYLE_NONE', '2': 0},
    {'1': 'BORDER_STYLE_SOLID', '2': 1},
  ],
};

/// Descriptor for `BorderStyle`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List borderStyleDescriptor = $convert.base64Decode(
    'CgtCb3JkZXJTdHlsZRIVChFCT1JERVJfU1RZTEVfTk9ORRAAEhYKEkJPUkRFUl9TVFlMRV9TT0'
    'xJRBAB');

@$core.Deprecated('Use mainAxisAlignmentDescriptor instead')
const MainAxisAlignment$json = {
  '1': 'MainAxisAlignment',
  '2': [
    {'1': 'MAIN_AXIS_ALIGNMENT_START', '2': 0},
    {'1': 'MAIN_AXIS_ALIGNMENT_END', '2': 1},
    {'1': 'MAIN_AXIS_ALIGNMENT_CENTER', '2': 2},
    {'1': 'MAIN_AXIS_ALIGNMENT_SPACE_BETWEEN', '2': 3},
    {'1': 'MAIN_AXIS_ALIGNMENT_SPACE_AROUND', '2': 4},
    {'1': 'MAIN_AXIS_ALIGNMENT_SPACE_EVENLY', '2': 5},
  ],
};

/// Descriptor for `MainAxisAlignment`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List mainAxisAlignmentDescriptor = $convert.base64Decode(
    'ChFNYWluQXhpc0FsaWdubWVudBIdChlNQUlOX0FYSVNfQUxJR05NRU5UX1NUQVJUEAASGwoXTU'
    'FJTl9BWElTX0FMSUdOTUVOVF9FTkQQARIeChpNQUlOX0FYSVNfQUxJR05NRU5UX0NFTlRFUhAC'
    'EiUKIU1BSU5fQVhJU19BTElHTk1FTlRfU1BBQ0VfQkVUV0VFThADEiQKIE1BSU5fQVhJU19BTE'
    'lHTk1FTlRfU1BBQ0VfQVJPVU5EEAQSJAogTUFJTl9BWElTX0FMSUdOTUVOVF9TUEFDRV9FVkVO'
    'TFkQBQ==');

@$core.Deprecated('Use crossAxisAlignmentDescriptor instead')
const CrossAxisAlignment$json = {
  '1': 'CrossAxisAlignment',
  '2': [
    {'1': 'CROSS_AXIS_ALIGNMENT_START', '2': 0},
    {'1': 'CROSS_AXIS_ALIGNMENT_END', '2': 1},
    {'1': 'CROSS_AXIS_ALIGNMENT_CENTER', '2': 2},
    {'1': 'CROSS_AXIS_ALIGNMENT_STRETCH', '2': 3},
    {'1': 'CROSS_AXIS_ALIGNMENT_BASELINE', '2': 4},
  ],
};

/// Descriptor for `CrossAxisAlignment`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List crossAxisAlignmentDescriptor = $convert.base64Decode(
    'ChJDcm9zc0F4aXNBbGlnbm1lbnQSHgoaQ1JPU1NfQVhJU19BTElHTk1FTlRfU1RBUlQQABIcCh'
    'hDUk9TU19BWElTX0FMSUdOTUVOVF9FTkQQARIfChtDUk9TU19BWElTX0FMSUdOTUVOVF9DRU5U'
    'RVIQAhIgChxDUk9TU19BWElTX0FMSUdOTUVOVF9TVFJFVENIEAMSIQodQ1JPU1NfQVhJU19BTE'
    'lHTk1FTlRfQkFTRUxJTkUQBA==');

@$core.Deprecated('Use boxFitDescriptor instead')
const BoxFit$json = {
  '1': 'BoxFit',
  '2': [
    {'1': 'BOX_FIT_FILL', '2': 0},
    {'1': 'BOX_FIT_CONTAIN', '2': 1},
    {'1': 'BOX_FIT_COVER', '2': 2},
    {'1': 'BOX_FIT_FIT_WIDTH', '2': 3},
    {'1': 'BOX_FIT_FIT_HEIGHT', '2': 4},
    {'1': 'BOX_FIT_NONE', '2': 5},
    {'1': 'BOX_FIT_SCALE_DOWN', '2': 6},
  ],
};

/// Descriptor for `BoxFit`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List boxFitDescriptor = $convert.base64Decode(
    'CgZCb3hGaXQSEAoMQk9YX0ZJVF9GSUxMEAASEwoPQk9YX0ZJVF9DT05UQUlOEAESEQoNQk9YX0'
    'ZJVF9DT1ZFUhACEhUKEUJPWF9GSVRfRklUX1dJRFRIEAMSFgoSQk9YX0ZJVF9GSVRfSEVJR0hU'
    'EAQSEAoMQk9YX0ZJVF9OT05FEAUSFgoSQk9YX0ZJVF9TQ0FMRV9ET1dOEAY=');

@$core.Deprecated('Use stackAlignmentDescriptor instead')
const StackAlignment$json = {
  '1': 'StackAlignment',
  '2': [
    {'1': 'STACK_ALIGNMENT_TOP_LEFT', '2': 0},
    {'1': 'STACK_ALIGNMENT_TOP_CENTER', '2': 1},
  ],
};

/// Descriptor for `StackAlignment`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List stackAlignmentDescriptor = $convert.base64Decode(
    'Cg5TdGFja0FsaWdubWVudBIcChhTVEFDS19BTElHTk1FTlRfVE9QX0xFRlQQABIeChpTVEFDS1'
    '9BTElHTk1FTlRfVE9QX0NFTlRFUhAB');

@$core.Deprecated('Use widgetDescriptor instead')
const Widget$json = {
  '1': 'Widget',
  '2': [
    {
      '1': 'leaf',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.ui.LeafWidget',
      '9': 0,
      '10': 'leaf'
    },
    {
      '1': 'single_child',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.ui.SingleChildWidget',
      '9': 0,
      '10': 'singleChild'
    },
    {
      '1': 'multi_child',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.ui.MultiChildWidget',
      '9': 0,
      '10': 'multiChild'
    },
    {'1': 'id', '3': 10, '4': 1, '5': 9, '10': 'id'},
    {
      '1': 'padding',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.ui.EdgeInsets',
      '10': 'padding'
    },
    {
      '1': 'margin',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.ui.EdgeInsets',
      '10': 'margin'
    },
    {'1': 'values', '3': 13, '4': 3, '5': 11, '6': '.ui.Value', '10': 'values'},
  ],
  '8': [
    {'1': 'widget'},
  ],
};

/// Descriptor for `Widget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List widgetDescriptor = $convert.base64Decode(
    'CgZXaWRnZXQSJAoEbGVhZhgBIAEoCzIOLnVpLkxlYWZXaWRnZXRIAFIEbGVhZhI6CgxzaW5nbG'
    'VfY2hpbGQYAiABKAsyFS51aS5TaW5nbGVDaGlsZFdpZGdldEgAUgtzaW5nbGVDaGlsZBI3Cgtt'
    'dWx0aV9jaGlsZBgDIAEoCzIULnVpLk11bHRpQ2hpbGRXaWRnZXRIAFIKbXVsdGlDaGlsZBIOCg'
    'JpZBgKIAEoCVICaWQSKAoHcGFkZGluZxgLIAEoCzIOLnVpLkVkZ2VJbnNldHNSB3BhZGRpbmcS'
    'JgoGbWFyZ2luGAwgASgLMg4udWkuRWRnZUluc2V0c1IGbWFyZ2luEiEKBnZhbHVlcxgNIAMoCz'
    'IJLnVpLlZhbHVlUgZ2YWx1ZXNCCAoGd2lkZ2V0');

@$core.Deprecated('Use leafWidgetDescriptor instead')
const LeafWidget$json = {
  '1': 'LeafWidget',
  '2': [
    {
      '1': 'text',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.ui.Text',
      '9': 0,
      '10': 'text'
    },
    {
      '1': 'image',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.ui.Image',
      '9': 0,
      '10': 'image'
    },
    {
      '1': 'button',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.ui.Button',
      '9': 0,
      '10': 'button'
    },
    {
      '1': 'icon',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.ui.Icon',
      '9': 0,
      '10': 'icon'
    },
  ],
  '8': [
    {'1': 'leaf_child'},
  ],
};

/// Descriptor for `LeafWidget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List leafWidgetDescriptor = $convert.base64Decode(
    'CgpMZWFmV2lkZ2V0Eh4KBHRleHQYASABKAsyCC51aS5UZXh0SABSBHRleHQSIQoFaW1hZ2UYAi'
    'ABKAsyCS51aS5JbWFnZUgAUgVpbWFnZRIkCgZidXR0b24YAyABKAsyCi51aS5CdXR0b25IAFIG'
    'YnV0dG9uEh4KBGljb24YBCABKAsyCC51aS5JY29uSABSBGljb25CDAoKbGVhZl9jaGlsZA==');

@$core.Deprecated('Use singleChildWidgetDescriptor instead')
const SingleChildWidget$json = {
  '1': 'SingleChildWidget',
  '2': [
    {
      '1': 'container',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.ui.Container',
      '9': 0,
      '10': 'container'
    },
    {
      '1': 'center',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.ui.Center',
      '9': 0,
      '10': 'center'
    },
    {
      '1': 'padding',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.ui.Padding',
      '9': 0,
      '10': 'padding'
    },
    {
      '1': 'stateful_container',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.ui.StatefulContainer',
      '9': 0,
      '10': 'statefulContainer'
    },
    {'1': 'child', '3': 5, '4': 1, '5': 11, '6': '.ui.Widget', '10': 'child'},
  ],
  '8': [
    {'1': 'single_child'},
  ],
};

/// Descriptor for `SingleChildWidget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List singleChildWidgetDescriptor = $convert.base64Decode(
    'ChFTaW5nbGVDaGlsZFdpZGdldBItCgljb250YWluZXIYASABKAsyDS51aS5Db250YWluZXJIAF'
    'IJY29udGFpbmVyEiQKBmNlbnRlchgCIAEoCzIKLnVpLkNlbnRlckgAUgZjZW50ZXISJwoHcGFk'
    'ZGluZxgDIAEoCzILLnVpLlBhZGRpbmdIAFIHcGFkZGluZxJGChJzdGF0ZWZ1bF9jb250YWluZX'
    'IYBCABKAsyFS51aS5TdGF0ZWZ1bENvbnRhaW5lckgAUhFzdGF0ZWZ1bENvbnRhaW5lchIgCgVj'
    'aGlsZBgFIAEoCzIKLnVpLldpZGdldFIFY2hpbGRCDgoMc2luZ2xlX2NoaWxk');

@$core.Deprecated('Use multiChildWidgetDescriptor instead')
const MultiChildWidget$json = {
  '1': 'MultiChildWidget',
  '2': [
    {
      '1': 'column',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.ui.Column',
      '9': 0,
      '10': 'column'
    },
    {'1': 'row', '3': 2, '4': 1, '5': 11, '6': '.ui.Row', '9': 0, '10': 'row'},
    {
      '1': 'stack',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.ui.Stack',
      '9': 0,
      '10': 'stack'
    },
    {
      '1': 'children',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.ui.Widget',
      '10': 'children'
    },
  ],
  '8': [
    {'1': 'multi_child'},
  ],
};

/// Descriptor for `MultiChildWidget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List multiChildWidgetDescriptor = $convert.base64Decode(
    'ChBNdWx0aUNoaWxkV2lkZ2V0EiQKBmNvbHVtbhgBIAEoCzIKLnVpLkNvbHVtbkgAUgZjb2x1bW'
    '4SGwoDcm93GAIgASgLMgcudWkuUm93SABSA3JvdxIhCgVzdGFjaxgDIAEoCzIJLnVpLlN0YWNr'
    'SABSBXN0YWNrEiYKCGNoaWxkcmVuGAQgAygLMgoudWkuV2lkZ2V0UghjaGlsZHJlbkINCgttdW'
    'x0aV9jaGlsZA==');

@$core.Deprecated('Use textDescriptor instead')
const Text$json = {
  '1': 'Text',
  '2': [
    {'1': 'data', '3': 1, '4': 1, '5': 9, '10': 'data'},
    {'1': 'fontSize', '3': 2, '4': 1, '5': 1, '10': 'fontSize'},
    {'1': 'color', '3': 3, '4': 1, '5': 9, '10': 'color'},
  ],
};

/// Descriptor for `Text`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List textDescriptor = $convert.base64Decode(
    'CgRUZXh0EhIKBGRhdGEYASABKAlSBGRhdGESGgoIZm9udFNpemUYAiABKAFSCGZvbnRTaXplEh'
    'QKBWNvbG9yGAMgASgJUgVjb2xvcg==');

@$core.Deprecated('Use imageDescriptor instead')
const Image$json = {
  '1': 'Image',
  '2': [
    {'1': 'url', '3': 1, '4': 1, '5': 9, '10': 'url'},
    {'1': 'width', '3': 2, '4': 1, '5': 1, '10': 'width'},
    {'1': 'height', '3': 3, '4': 1, '5': 1, '10': 'height'},
    {'1': 'fit', '3': 4, '4': 1, '5': 14, '6': '.ui.BoxFit', '10': 'fit'},
  ],
};

/// Descriptor for `Image`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List imageDescriptor = $convert.base64Decode(
    'CgVJbWFnZRIQCgN1cmwYASABKAlSA3VybBIUCgV3aWR0aBgCIAEoAVIFd2lkdGgSFgoGaGVpZ2'
    'h0GAMgASgBUgZoZWlnaHQSHAoDZml0GAQgASgOMgoudWkuQm94Rml0UgNmaXQ=');

@$core.Deprecated('Use buttonDescriptor instead')
const Button$json = {
  '1': 'Button',
  '2': [
    {'1': 'child', '3': 1, '4': 1, '5': 11, '6': '.ui.Widget', '10': 'child'},
    {
      '1': 'actions',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.ui.Action',
      '10': 'actions'
    },
  ],
};

/// Descriptor for `Button`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List buttonDescriptor = $convert.base64Decode(
    'CgZCdXR0b24SIAoFY2hpbGQYASABKAsyCi51aS5XaWRnZXRSBWNoaWxkEiQKB2FjdGlvbnMYAi'
    'ADKAsyCi51aS5BY3Rpb25SB2FjdGlvbnM=');

@$core.Deprecated('Use iconDescriptor instead')
const Icon$json = {
  '1': 'Icon',
  '2': [
    {'1': 'code_point', '3': 1, '4': 1, '5': 9, '10': 'codePoint'},
    {'1': 'size', '3': 2, '4': 1, '5': 1, '10': 'size'},
    {'1': 'color', '3': 3, '4': 1, '5': 9, '10': 'color'},
  ],
};

/// Descriptor for `Icon`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List iconDescriptor = $convert.base64Decode(
    'CgRJY29uEh0KCmNvZGVfcG9pbnQYASABKAlSCWNvZGVQb2ludBISCgRzaXplGAIgASgBUgRzaX'
    'plEhQKBWNvbG9yGAMgASgJUgVjb2xvcg==');

@$core.Deprecated('Use containerDescriptor instead')
const Container$json = {
  '1': 'Container',
  '2': [
    {'1': 'width', '3': 1, '4': 1, '5': 1, '10': 'width'},
    {'1': 'height', '3': 2, '4': 1, '5': 1, '10': 'height'},
    {'1': 'color', '3': 3, '4': 1, '5': 9, '10': 'color'},
    {'1': 'border', '3': 4, '4': 1, '5': 11, '6': '.ui.Border', '10': 'border'},
  ],
};

/// Descriptor for `Container`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List containerDescriptor = $convert.base64Decode(
    'CglDb250YWluZXISFAoFd2lkdGgYASABKAFSBXdpZHRoEhYKBmhlaWdodBgCIAEoAVIGaGVpZ2'
    'h0EhQKBWNvbG9yGAMgASgJUgVjb2xvchIiCgZib3JkZXIYBCABKAsyCi51aS5Cb3JkZXJSBmJv'
    'cmRlcg==');

@$core.Deprecated('Use centerDescriptor instead')
const Center$json = {
  '1': 'Center',
};

/// Descriptor for `Center`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List centerDescriptor =
    $convert.base64Decode('CgZDZW50ZXI=');

@$core.Deprecated('Use paddingDescriptor instead')
const Padding$json = {
  '1': 'Padding',
  '2': [
    {
      '1': 'insets',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.ui.EdgeInsets',
      '10': 'insets'
    },
  ],
};

/// Descriptor for `Padding`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List paddingDescriptor = $convert.base64Decode(
    'CgdQYWRkaW5nEiYKBmluc2V0cxgBIAEoCzIOLnVpLkVkZ2VJbnNldHNSBmluc2V0cw==');

@$core.Deprecated('Use statefulContainerDescriptor instead')
const StatefulContainer$json = {
  '1': 'StatefulContainer',
  '2': [
    {'1': 'values', '3': 1, '4': 3, '5': 11, '6': '.ui.Value', '10': 'values'},
  ],
};

/// Descriptor for `StatefulContainer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List statefulContainerDescriptor = $convert.base64Decode(
    'ChFTdGF0ZWZ1bENvbnRhaW5lchIhCgZ2YWx1ZXMYASADKAsyCS51aS5WYWx1ZVIGdmFsdWVz');

@$core.Deprecated('Use columnDescriptor instead')
const Column$json = {
  '1': 'Column',
  '2': [
    {
      '1': 'main_axis_alignment',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.ui.MainAxisAlignment',
      '10': 'mainAxisAlignment'
    },
    {
      '1': 'cross_axis_alignment',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.ui.CrossAxisAlignment',
      '10': 'crossAxisAlignment'
    },
  ],
};

/// Descriptor for `Column`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List columnDescriptor = $convert.base64Decode(
    'CgZDb2x1bW4SRQoTbWFpbl9heGlzX2FsaWdubWVudBgBIAEoDjIVLnVpLk1haW5BeGlzQWxpZ2'
    '5tZW50UhFtYWluQXhpc0FsaWdubWVudBJIChRjcm9zc19heGlzX2FsaWdubWVudBgCIAEoDjIW'
    'LnVpLkNyb3NzQXhpc0FsaWdubWVudFISY3Jvc3NBeGlzQWxpZ25tZW50');

@$core.Deprecated('Use rowDescriptor instead')
const Row$json = {
  '1': 'Row',
  '2': [
    {
      '1': 'main_axis_alignment',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.ui.MainAxisAlignment',
      '10': 'mainAxisAlignment'
    },
    {
      '1': 'cross_axis_alignment',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.ui.CrossAxisAlignment',
      '10': 'crossAxisAlignment'
    },
  ],
};

/// Descriptor for `Row`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rowDescriptor = $convert.base64Decode(
    'CgNSb3cSRQoTbWFpbl9heGlzX2FsaWdubWVudBgBIAEoDjIVLnVpLk1haW5BeGlzQWxpZ25tZW'
    '50UhFtYWluQXhpc0FsaWdubWVudBJIChRjcm9zc19heGlzX2FsaWdubWVudBgCIAEoDjIWLnVp'
    'LkNyb3NzQXhpc0FsaWdubWVudFISY3Jvc3NBeGlzQWxpZ25tZW50');

@$core.Deprecated('Use stackDescriptor instead')
const Stack$json = {
  '1': 'Stack',
  '2': [
    {
      '1': 'alignment',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.ui.StackAlignment',
      '10': 'alignment'
    },
  ],
};

/// Descriptor for `Stack`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List stackDescriptor = $convert.base64Decode(
    'CgVTdGFjaxIwCglhbGlnbm1lbnQYASABKA4yEi51aS5TdGFja0FsaWdubWVudFIJYWxpZ25tZW'
    '50');

@$core.Deprecated('Use edgeInsetsDescriptor instead')
const EdgeInsets$json = {
  '1': 'EdgeInsets',
  '2': [
    {'1': 'left', '3': 1, '4': 1, '5': 1, '10': 'left'},
    {'1': 'top', '3': 2, '4': 1, '5': 1, '10': 'top'},
    {'1': 'right', '3': 3, '4': 1, '5': 1, '10': 'right'},
    {'1': 'bottom', '3': 4, '4': 1, '5': 1, '10': 'bottom'},
  ],
};

/// Descriptor for `EdgeInsets`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List edgeInsetsDescriptor = $convert.base64Decode(
    'CgpFZGdlSW5zZXRzEhIKBGxlZnQYASABKAFSBGxlZnQSEAoDdG9wGAIgASgBUgN0b3ASFAoFcm'
    'lnaHQYAyABKAFSBXJpZ2h0EhYKBmJvdHRvbRgEIAEoAVIGYm90dG9t');

@$core.Deprecated('Use borderDescriptor instead')
const Border$json = {
  '1': 'Border',
  '2': [
    {'1': 'color', '3': 1, '4': 1, '5': 9, '10': 'color'},
    {'1': 'width', '3': 2, '4': 1, '5': 1, '10': 'width'},
    {
      '1': 'style',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.ui.BorderStyle',
      '10': 'style'
    },
  ],
};

/// Descriptor for `Border`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List borderDescriptor = $convert.base64Decode(
    'CgZCb3JkZXISFAoFY29sb3IYASABKAlSBWNvbG9yEhQKBXdpZHRoGAIgASgBUgV3aWR0aBIlCg'
    'VzdHlsZRgDIAEoDjIPLnVpLkJvcmRlclN0eWxlUgVzdHlsZQ==');
