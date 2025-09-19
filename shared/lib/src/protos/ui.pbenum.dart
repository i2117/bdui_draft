// This is a generated file - do not edit.
//
// Generated from protos/ui.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class BorderStyle extends $pb.ProtobufEnum {
  static const BorderStyle BORDER_STYLE_NONE =
      BorderStyle._(0, _omitEnumNames ? '' : 'BORDER_STYLE_NONE');
  static const BorderStyle BORDER_STYLE_SOLID =
      BorderStyle._(1, _omitEnumNames ? '' : 'BORDER_STYLE_SOLID');

  static const $core.List<BorderStyle> values = <BorderStyle>[
    BORDER_STYLE_NONE,
    BORDER_STYLE_SOLID,
  ];

  static final $core.List<BorderStyle?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static BorderStyle? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BorderStyle._(super.value, super.name);
}

class MainAxisAlignment extends $pb.ProtobufEnum {
  static const MainAxisAlignment MAIN_AXIS_ALIGNMENT_START =
      MainAxisAlignment._(0, _omitEnumNames ? '' : 'MAIN_AXIS_ALIGNMENT_START');
  static const MainAxisAlignment MAIN_AXIS_ALIGNMENT_END =
      MainAxisAlignment._(1, _omitEnumNames ? '' : 'MAIN_AXIS_ALIGNMENT_END');
  static const MainAxisAlignment MAIN_AXIS_ALIGNMENT_CENTER =
      MainAxisAlignment._(
          2, _omitEnumNames ? '' : 'MAIN_AXIS_ALIGNMENT_CENTER');
  static const MainAxisAlignment MAIN_AXIS_ALIGNMENT_SPACE_BETWEEN =
      MainAxisAlignment._(
          3, _omitEnumNames ? '' : 'MAIN_AXIS_ALIGNMENT_SPACE_BETWEEN');
  static const MainAxisAlignment MAIN_AXIS_ALIGNMENT_SPACE_AROUND =
      MainAxisAlignment._(
          4, _omitEnumNames ? '' : 'MAIN_AXIS_ALIGNMENT_SPACE_AROUND');
  static const MainAxisAlignment MAIN_AXIS_ALIGNMENT_SPACE_EVENLY =
      MainAxisAlignment._(
          5, _omitEnumNames ? '' : 'MAIN_AXIS_ALIGNMENT_SPACE_EVENLY');

  static const $core.List<MainAxisAlignment> values = <MainAxisAlignment>[
    MAIN_AXIS_ALIGNMENT_START,
    MAIN_AXIS_ALIGNMENT_END,
    MAIN_AXIS_ALIGNMENT_CENTER,
    MAIN_AXIS_ALIGNMENT_SPACE_BETWEEN,
    MAIN_AXIS_ALIGNMENT_SPACE_AROUND,
    MAIN_AXIS_ALIGNMENT_SPACE_EVENLY,
  ];

  static final $core.List<MainAxisAlignment?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static MainAxisAlignment? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MainAxisAlignment._(super.value, super.name);
}

class CrossAxisAlignment extends $pb.ProtobufEnum {
  static const CrossAxisAlignment CROSS_AXIS_ALIGNMENT_START =
      CrossAxisAlignment._(
          0, _omitEnumNames ? '' : 'CROSS_AXIS_ALIGNMENT_START');
  static const CrossAxisAlignment CROSS_AXIS_ALIGNMENT_END =
      CrossAxisAlignment._(1, _omitEnumNames ? '' : 'CROSS_AXIS_ALIGNMENT_END');
  static const CrossAxisAlignment CROSS_AXIS_ALIGNMENT_CENTER =
      CrossAxisAlignment._(
          2, _omitEnumNames ? '' : 'CROSS_AXIS_ALIGNMENT_CENTER');
  static const CrossAxisAlignment CROSS_AXIS_ALIGNMENT_STRETCH =
      CrossAxisAlignment._(
          3, _omitEnumNames ? '' : 'CROSS_AXIS_ALIGNMENT_STRETCH');
  static const CrossAxisAlignment CROSS_AXIS_ALIGNMENT_BASELINE =
      CrossAxisAlignment._(
          4, _omitEnumNames ? '' : 'CROSS_AXIS_ALIGNMENT_BASELINE');

  static const $core.List<CrossAxisAlignment> values = <CrossAxisAlignment>[
    CROSS_AXIS_ALIGNMENT_START,
    CROSS_AXIS_ALIGNMENT_END,
    CROSS_AXIS_ALIGNMENT_CENTER,
    CROSS_AXIS_ALIGNMENT_STRETCH,
    CROSS_AXIS_ALIGNMENT_BASELINE,
  ];

  static final $core.List<CrossAxisAlignment?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static CrossAxisAlignment? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CrossAxisAlignment._(super.value, super.name);
}

class BoxFit extends $pb.ProtobufEnum {
  static const BoxFit BOX_FIT_FILL =
      BoxFit._(0, _omitEnumNames ? '' : 'BOX_FIT_FILL');
  static const BoxFit BOX_FIT_CONTAIN =
      BoxFit._(1, _omitEnumNames ? '' : 'BOX_FIT_CONTAIN');
  static const BoxFit BOX_FIT_COVER =
      BoxFit._(2, _omitEnumNames ? '' : 'BOX_FIT_COVER');
  static const BoxFit BOX_FIT_FIT_WIDTH =
      BoxFit._(3, _omitEnumNames ? '' : 'BOX_FIT_FIT_WIDTH');
  static const BoxFit BOX_FIT_FIT_HEIGHT =
      BoxFit._(4, _omitEnumNames ? '' : 'BOX_FIT_FIT_HEIGHT');
  static const BoxFit BOX_FIT_NONE =
      BoxFit._(5, _omitEnumNames ? '' : 'BOX_FIT_NONE');
  static const BoxFit BOX_FIT_SCALE_DOWN =
      BoxFit._(6, _omitEnumNames ? '' : 'BOX_FIT_SCALE_DOWN');

  static const $core.List<BoxFit> values = <BoxFit>[
    BOX_FIT_FILL,
    BOX_FIT_CONTAIN,
    BOX_FIT_COVER,
    BOX_FIT_FIT_WIDTH,
    BOX_FIT_FIT_HEIGHT,
    BOX_FIT_NONE,
    BOX_FIT_SCALE_DOWN,
  ];

  static final $core.List<BoxFit?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static BoxFit? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BoxFit._(super.value, super.name);
}

class StackAlignment extends $pb.ProtobufEnum {
  static const StackAlignment STACK_ALIGNMENT_TOP_LEFT =
      StackAlignment._(0, _omitEnumNames ? '' : 'STACK_ALIGNMENT_TOP_LEFT');
  static const StackAlignment STACK_ALIGNMENT_TOP_CENTER =
      StackAlignment._(1, _omitEnumNames ? '' : 'STACK_ALIGNMENT_TOP_CENTER');

  static const $core.List<StackAlignment> values = <StackAlignment>[
    STACK_ALIGNMENT_TOP_LEFT,
    STACK_ALIGNMENT_TOP_CENTER,
  ];

  static final $core.List<StackAlignment?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static StackAlignment? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StackAlignment._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
