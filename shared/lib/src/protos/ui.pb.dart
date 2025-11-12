// This is a generated file - do not edit.
//
// Generated from ui.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'action.pb.dart' as $0;
import 'ui.pbenum.dart';
import 'value.pb.dart' as $2;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'ui.pbenum.dart';

enum Widget_Widget { leaf, singleChild, multiChild, notSet }

/// Базовое сообщение, которое будет содержать любой виджет
class Widget extends $pb.GeneratedMessage {
  factory Widget({
    LeafWidget? leaf,
    SingleChildWidget? singleChild,
    MultiChildWidget? multiChild,
    $core.String? id,
    EdgeInsets? padding,
    EdgeInsets? margin,
    $core.Iterable<$2.Value>? values,
  }) {
    final result = create();
    if (leaf != null) result.leaf = leaf;
    if (singleChild != null) result.singleChild = singleChild;
    if (multiChild != null) result.multiChild = multiChild;
    if (id != null) result.id = id;
    if (padding != null) result.padding = padding;
    if (margin != null) result.margin = margin;
    if (values != null) result.values.addAll(values);
    return result;
  }

  Widget._();

  factory Widget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Widget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Widget_Widget> _Widget_WidgetByTag = {
    1: Widget_Widget.leaf,
    2: Widget_Widget.singleChild,
    3: Widget_Widget.multiChild,
    0: Widget_Widget.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Widget',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..oo(0, [1, 2, 3])
    ..aOM<LeafWidget>(1, _omitFieldNames ? '' : 'leaf',
        subBuilder: LeafWidget.create)
    ..aOM<SingleChildWidget>(2, _omitFieldNames ? '' : 'singleChild',
        subBuilder: SingleChildWidget.create)
    ..aOM<MultiChildWidget>(3, _omitFieldNames ? '' : 'multiChild',
        subBuilder: MultiChildWidget.create)
    ..aOS(10, _omitFieldNames ? '' : 'id')
    ..aOM<EdgeInsets>(11, _omitFieldNames ? '' : 'padding',
        subBuilder: EdgeInsets.create)
    ..aOM<EdgeInsets>(12, _omitFieldNames ? '' : 'margin',
        subBuilder: EdgeInsets.create)
    ..pc<$2.Value>(13, _omitFieldNames ? '' : 'values', $pb.PbFieldType.PM,
        subBuilder: $2.Value.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Widget clone() => Widget()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Widget copyWith(void Function(Widget) updates) =>
      super.copyWith((message) => updates(message as Widget)) as Widget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Widget create() => Widget._();
  @$core.override
  Widget createEmptyInstance() => create();
  static $pb.PbList<Widget> createRepeated() => $pb.PbList<Widget>();
  @$core.pragma('dart2js:noInline')
  static Widget getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Widget>(create);
  static Widget? _defaultInstance;

  Widget_Widget whichWidget() => _Widget_WidgetByTag[$_whichOneof(0)]!;
  void clearWidget() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  LeafWidget get leaf => $_getN(0);
  @$pb.TagNumber(1)
  set leaf(LeafWidget value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLeaf() => $_has(0);
  @$pb.TagNumber(1)
  void clearLeaf() => $_clearField(1);
  @$pb.TagNumber(1)
  LeafWidget ensureLeaf() => $_ensure(0);

  @$pb.TagNumber(2)
  SingleChildWidget get singleChild => $_getN(1);
  @$pb.TagNumber(2)
  set singleChild(SingleChildWidget value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSingleChild() => $_has(1);
  @$pb.TagNumber(2)
  void clearSingleChild() => $_clearField(2);
  @$pb.TagNumber(2)
  SingleChildWidget ensureSingleChild() => $_ensure(1);

  @$pb.TagNumber(3)
  MultiChildWidget get multiChild => $_getN(2);
  @$pb.TagNumber(3)
  set multiChild(MultiChildWidget value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasMultiChild() => $_has(2);
  @$pb.TagNumber(3)
  void clearMultiChild() => $_clearField(3);
  @$pb.TagNumber(3)
  MultiChildWidget ensureMultiChild() => $_ensure(2);

  /// Общие свойства для ВСЕХ виджетов (опционально)
  @$pb.TagNumber(10)
  $core.String get id => $_getSZ(3);
  @$pb.TagNumber(10)
  set id($core.String value) => $_setString(3, value);
  @$pb.TagNumber(10)
  $core.bool hasId() => $_has(3);
  @$pb.TagNumber(10)
  void clearId() => $_clearField(10);

  @$pb.TagNumber(11)
  EdgeInsets get padding => $_getN(4);
  @$pb.TagNumber(11)
  set padding(EdgeInsets value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasPadding() => $_has(4);
  @$pb.TagNumber(11)
  void clearPadding() => $_clearField(11);
  @$pb.TagNumber(11)
  EdgeInsets ensurePadding() => $_ensure(4);

  @$pb.TagNumber(12)
  EdgeInsets get margin => $_getN(5);
  @$pb.TagNumber(12)
  set margin(EdgeInsets value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasMargin() => $_has(5);
  @$pb.TagNumber(12)
  void clearMargin() => $_clearField(12);
  @$pb.TagNumber(12)
  EdgeInsets ensureMargin() => $_ensure(5);

  @$pb.TagNumber(13)
  $pb.PbList<$2.Value> get values => $_getList(6);
}

enum LeafWidget_LeafChild { text, image, button, icon, notSet }

/// Лист (не имеет детей)
class LeafWidget extends $pb.GeneratedMessage {
  factory LeafWidget({
    Text? text,
    Image? image,
    Button? button,
    Icon? icon,
  }) {
    final result = create();
    if (text != null) result.text = text;
    if (image != null) result.image = image;
    if (button != null) result.button = button;
    if (icon != null) result.icon = icon;
    return result;
  }

  LeafWidget._();

  factory LeafWidget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory LeafWidget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, LeafWidget_LeafChild>
      _LeafWidget_LeafChildByTag = {
    1: LeafWidget_LeafChild.text,
    2: LeafWidget_LeafChild.image,
    3: LeafWidget_LeafChild.button,
    4: LeafWidget_LeafChild.icon,
    0: LeafWidget_LeafChild.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LeafWidget',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..oo(0, [1, 2, 3, 4])
    ..aOM<Text>(1, _omitFieldNames ? '' : 'text', subBuilder: Text.create)
    ..aOM<Image>(2, _omitFieldNames ? '' : 'image', subBuilder: Image.create)
    ..aOM<Button>(3, _omitFieldNames ? '' : 'button', subBuilder: Button.create)
    ..aOM<Icon>(4, _omitFieldNames ? '' : 'icon', subBuilder: Icon.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeafWidget clone() => LeafWidget()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeafWidget copyWith(void Function(LeafWidget) updates) =>
      super.copyWith((message) => updates(message as LeafWidget)) as LeafWidget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static LeafWidget create() => LeafWidget._();
  @$core.override
  LeafWidget createEmptyInstance() => create();
  static $pb.PbList<LeafWidget> createRepeated() => $pb.PbList<LeafWidget>();
  @$core.pragma('dart2js:noInline')
  static LeafWidget getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LeafWidget>(create);
  static LeafWidget? _defaultInstance;

  LeafWidget_LeafChild whichLeafChild() =>
      _LeafWidget_LeafChildByTag[$_whichOneof(0)]!;
  void clearLeafChild() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  Text get text => $_getN(0);
  @$pb.TagNumber(1)
  set text(Text value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);
  @$pb.TagNumber(1)
  Text ensureText() => $_ensure(0);

  @$pb.TagNumber(2)
  Image get image => $_getN(1);
  @$pb.TagNumber(2)
  set image(Image value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasImage() => $_has(1);
  @$pb.TagNumber(2)
  void clearImage() => $_clearField(2);
  @$pb.TagNumber(2)
  Image ensureImage() => $_ensure(1);

  @$pb.TagNumber(3)
  Button get button => $_getN(2);
  @$pb.TagNumber(3)
  set button(Button value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasButton() => $_has(2);
  @$pb.TagNumber(3)
  void clearButton() => $_clearField(3);
  @$pb.TagNumber(3)
  Button ensureButton() => $_ensure(2);

  @$pb.TagNumber(4)
  Icon get icon => $_getN(3);
  @$pb.TagNumber(4)
  set icon(Icon value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasIcon() => $_has(3);
  @$pb.TagNumber(4)
  void clearIcon() => $_clearField(4);
  @$pb.TagNumber(4)
  Icon ensureIcon() => $_ensure(3);
}

enum SingleChildWidget_SingleChild {
  container,
  center,
  padding,
  statefulContainer,
  notSet
}

/// Имеет одного ребенка
class SingleChildWidget extends $pb.GeneratedMessage {
  factory SingleChildWidget({
    Container? container,
    Center? center,
    Padding? padding,
    StatefulContainer? statefulContainer,
    Widget? child,
  }) {
    final result = create();
    if (container != null) result.container = container;
    if (center != null) result.center = center;
    if (padding != null) result.padding = padding;
    if (statefulContainer != null) result.statefulContainer = statefulContainer;
    if (child != null) result.child = child;
    return result;
  }

  SingleChildWidget._();

  factory SingleChildWidget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SingleChildWidget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, SingleChildWidget_SingleChild>
      _SingleChildWidget_SingleChildByTag = {
    1: SingleChildWidget_SingleChild.container,
    2: SingleChildWidget_SingleChild.center,
    3: SingleChildWidget_SingleChild.padding,
    4: SingleChildWidget_SingleChild.statefulContainer,
    0: SingleChildWidget_SingleChild.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SingleChildWidget',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..oo(0, [1, 2, 3, 4])
    ..aOM<Container>(1, _omitFieldNames ? '' : 'container',
        subBuilder: Container.create)
    ..aOM<Center>(2, _omitFieldNames ? '' : 'center', subBuilder: Center.create)
    ..aOM<Padding>(3, _omitFieldNames ? '' : 'padding',
        subBuilder: Padding.create)
    ..aOM<StatefulContainer>(4, _omitFieldNames ? '' : 'statefulContainer',
        subBuilder: StatefulContainer.create)
    ..aOM<Widget>(5, _omitFieldNames ? '' : 'child', subBuilder: Widget.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SingleChildWidget clone() => SingleChildWidget()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SingleChildWidget copyWith(void Function(SingleChildWidget) updates) =>
      super.copyWith((message) => updates(message as SingleChildWidget))
          as SingleChildWidget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SingleChildWidget create() => SingleChildWidget._();
  @$core.override
  SingleChildWidget createEmptyInstance() => create();
  static $pb.PbList<SingleChildWidget> createRepeated() =>
      $pb.PbList<SingleChildWidget>();
  @$core.pragma('dart2js:noInline')
  static SingleChildWidget getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SingleChildWidget>(create);
  static SingleChildWidget? _defaultInstance;

  SingleChildWidget_SingleChild whichSingleChild() =>
      _SingleChildWidget_SingleChildByTag[$_whichOneof(0)]!;
  void clearSingleChild() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  Container get container => $_getN(0);
  @$pb.TagNumber(1)
  set container(Container value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasContainer() => $_has(0);
  @$pb.TagNumber(1)
  void clearContainer() => $_clearField(1);
  @$pb.TagNumber(1)
  Container ensureContainer() => $_ensure(0);

  @$pb.TagNumber(2)
  Center get center => $_getN(1);
  @$pb.TagNumber(2)
  set center(Center value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCenter() => $_has(1);
  @$pb.TagNumber(2)
  void clearCenter() => $_clearField(2);
  @$pb.TagNumber(2)
  Center ensureCenter() => $_ensure(1);

  @$pb.TagNumber(3)
  Padding get padding => $_getN(2);
  @$pb.TagNumber(3)
  set padding(Padding value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPadding() => $_has(2);
  @$pb.TagNumber(3)
  void clearPadding() => $_clearField(3);
  @$pb.TagNumber(3)
  Padding ensurePadding() => $_ensure(2);

  @$pb.TagNumber(4)
  StatefulContainer get statefulContainer => $_getN(3);
  @$pb.TagNumber(4)
  set statefulContainer(StatefulContainer value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStatefulContainer() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatefulContainer() => $_clearField(4);
  @$pb.TagNumber(4)
  StatefulContainer ensureStatefulContainer() => $_ensure(3);

  @$pb.TagNumber(5)
  Widget get child => $_getN(4);
  @$pb.TagNumber(5)
  set child(Widget value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasChild() => $_has(4);
  @$pb.TagNumber(5)
  void clearChild() => $_clearField(5);
  @$pb.TagNumber(5)
  Widget ensureChild() => $_ensure(4);
}

enum MultiChildWidget_MultiChild { column, row, stack, notSet }

/// Имеет много детей
class MultiChildWidget extends $pb.GeneratedMessage {
  factory MultiChildWidget({
    Column? column,
    Row? row,
    Stack? stack,
    $core.Iterable<Widget>? children,
  }) {
    final result = create();
    if (column != null) result.column = column;
    if (row != null) result.row = row;
    if (stack != null) result.stack = stack;
    if (children != null) result.children.addAll(children);
    return result;
  }

  MultiChildWidget._();

  factory MultiChildWidget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MultiChildWidget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, MultiChildWidget_MultiChild>
      _MultiChildWidget_MultiChildByTag = {
    1: MultiChildWidget_MultiChild.column,
    2: MultiChildWidget_MultiChild.row,
    3: MultiChildWidget_MultiChild.stack,
    0: MultiChildWidget_MultiChild.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MultiChildWidget',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..oo(0, [1, 2, 3])
    ..aOM<Column>(1, _omitFieldNames ? '' : 'column', subBuilder: Column.create)
    ..aOM<Row>(2, _omitFieldNames ? '' : 'row', subBuilder: Row.create)
    ..aOM<Stack>(3, _omitFieldNames ? '' : 'stack', subBuilder: Stack.create)
    ..pc<Widget>(4, _omitFieldNames ? '' : 'children', $pb.PbFieldType.PM,
        subBuilder: Widget.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MultiChildWidget clone() => MultiChildWidget()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MultiChildWidget copyWith(void Function(MultiChildWidget) updates) =>
      super.copyWith((message) => updates(message as MultiChildWidget))
          as MultiChildWidget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MultiChildWidget create() => MultiChildWidget._();
  @$core.override
  MultiChildWidget createEmptyInstance() => create();
  static $pb.PbList<MultiChildWidget> createRepeated() =>
      $pb.PbList<MultiChildWidget>();
  @$core.pragma('dart2js:noInline')
  static MultiChildWidget getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MultiChildWidget>(create);
  static MultiChildWidget? _defaultInstance;

  MultiChildWidget_MultiChild whichMultiChild() =>
      _MultiChildWidget_MultiChildByTag[$_whichOneof(0)]!;
  void clearMultiChild() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  Column get column => $_getN(0);
  @$pb.TagNumber(1)
  set column(Column value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasColumn() => $_has(0);
  @$pb.TagNumber(1)
  void clearColumn() => $_clearField(1);
  @$pb.TagNumber(1)
  Column ensureColumn() => $_ensure(0);

  @$pb.TagNumber(2)
  Row get row => $_getN(1);
  @$pb.TagNumber(2)
  set row(Row value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRow() => $_has(1);
  @$pb.TagNumber(2)
  void clearRow() => $_clearField(2);
  @$pb.TagNumber(2)
  Row ensureRow() => $_ensure(1);

  @$pb.TagNumber(3)
  Stack get stack => $_getN(2);
  @$pb.TagNumber(3)
  set stack(Stack value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasStack() => $_has(2);
  @$pb.TagNumber(3)
  void clearStack() => $_clearField(3);
  @$pb.TagNumber(3)
  Stack ensureStack() => $_ensure(2);

  @$pb.TagNumber(4)
  $pb.PbList<Widget> get children => $_getList(3);
}

class Text extends $pb.GeneratedMessage {
  factory Text({
    $core.String? data,
    $core.double? fontSize,
    $core.String? color,
  }) {
    final result = create();
    if (data != null) result.data = data;
    if (fontSize != null) result.fontSize = fontSize;
    if (color != null) result.color = color;
    return result;
  }

  Text._();

  factory Text.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Text.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Text',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'data')
    ..a<$core.double>(2, _omitFieldNames ? '' : 'fontSize', $pb.PbFieldType.OD,
        protoName: 'fontSize')
    ..aOS(3, _omitFieldNames ? '' : 'color')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Text clone() => Text()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Text copyWith(void Function(Text) updates) =>
      super.copyWith((message) => updates(message as Text)) as Text;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Text create() => Text._();
  @$core.override
  Text createEmptyInstance() => create();
  static $pb.PbList<Text> createRepeated() => $pb.PbList<Text>();
  @$core.pragma('dart2js:noInline')
  static Text getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Text>(create);
  static Text? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get data => $_getSZ(0);
  @$pb.TagNumber(1)
  set data($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasData() => $_has(0);
  @$pb.TagNumber(1)
  void clearData() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get fontSize => $_getN(1);
  @$pb.TagNumber(2)
  set fontSize($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFontSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearFontSize() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get color => $_getSZ(2);
  @$pb.TagNumber(3)
  set color($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasColor() => $_has(2);
  @$pb.TagNumber(3)
  void clearColor() => $_clearField(3);
}

class Image extends $pb.GeneratedMessage {
  factory Image({
    $core.String? url,
    $core.double? width,
    $core.double? height,
    BoxFit? fit,
  }) {
    final result = create();
    if (url != null) result.url = url;
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    if (fit != null) result.fit = fit;
    return result;
  }

  Image._();

  factory Image.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Image.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Image',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'url')
    ..a<$core.double>(2, _omitFieldNames ? '' : 'width', $pb.PbFieldType.OD)
    ..a<$core.double>(3, _omitFieldNames ? '' : 'height', $pb.PbFieldType.OD)
    ..e<BoxFit>(4, _omitFieldNames ? '' : 'fit', $pb.PbFieldType.OE,
        defaultOrMaker: BoxFit.BOX_FIT_FILL,
        valueOf: BoxFit.valueOf,
        enumValues: BoxFit.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Image clone() => Image()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Image copyWith(void Function(Image) updates) =>
      super.copyWith((message) => updates(message as Image)) as Image;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Image create() => Image._();
  @$core.override
  Image createEmptyInstance() => create();
  static $pb.PbList<Image> createRepeated() => $pb.PbList<Image>();
  @$core.pragma('dart2js:noInline')
  static Image getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Image>(create);
  static Image? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get url => $_getSZ(0);
  @$pb.TagNumber(1)
  set url($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearUrl() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get width => $_getN(1);
  @$pb.TagNumber(2)
  set width($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWidth() => $_has(1);
  @$pb.TagNumber(2)
  void clearWidth() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get height => $_getN(2);
  @$pb.TagNumber(3)
  set height($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHeight() => $_has(2);
  @$pb.TagNumber(3)
  void clearHeight() => $_clearField(3);

  @$pb.TagNumber(4)
  BoxFit get fit => $_getN(3);
  @$pb.TagNumber(4)
  set fit(BoxFit value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFit() => $_has(3);
  @$pb.TagNumber(4)
  void clearFit() => $_clearField(4);
}

class Button extends $pb.GeneratedMessage {
  factory Button({
    Widget? child,
    $core.Iterable<$0.Action>? actions,
  }) {
    final result = create();
    if (child != null) result.child = child;
    if (actions != null) result.actions.addAll(actions);
    return result;
  }

  Button._();

  factory Button.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Button.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Button',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..aOM<Widget>(1, _omitFieldNames ? '' : 'child', subBuilder: Widget.create)
    ..pc<$0.Action>(2, _omitFieldNames ? '' : 'actions', $pb.PbFieldType.PM,
        subBuilder: $0.Action.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Button clone() => Button()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Button copyWith(void Function(Button) updates) =>
      super.copyWith((message) => updates(message as Button)) as Button;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Button create() => Button._();
  @$core.override
  Button createEmptyInstance() => create();
  static $pb.PbList<Button> createRepeated() => $pb.PbList<Button>();
  @$core.pragma('dart2js:noInline')
  static Button getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Button>(create);
  static Button? _defaultInstance;

  @$pb.TagNumber(1)
  Widget get child => $_getN(0);
  @$pb.TagNumber(1)
  set child(Widget value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChild() => $_has(0);
  @$pb.TagNumber(1)
  void clearChild() => $_clearField(1);
  @$pb.TagNumber(1)
  Widget ensureChild() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$0.Action> get actions => $_getList(1);
}

class Icon extends $pb.GeneratedMessage {
  factory Icon({
    $core.String? codePoint,
    $core.double? size,
    $core.String? color,
  }) {
    final result = create();
    if (codePoint != null) result.codePoint = codePoint;
    if (size != null) result.size = size;
    if (color != null) result.color = color;
    return result;
  }

  Icon._();

  factory Icon.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Icon.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Icon',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'codePoint')
    ..a<$core.double>(2, _omitFieldNames ? '' : 'size', $pb.PbFieldType.OD)
    ..aOS(3, _omitFieldNames ? '' : 'color')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Icon clone() => Icon()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Icon copyWith(void Function(Icon) updates) =>
      super.copyWith((message) => updates(message as Icon)) as Icon;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Icon create() => Icon._();
  @$core.override
  Icon createEmptyInstance() => create();
  static $pb.PbList<Icon> createRepeated() => $pb.PbList<Icon>();
  @$core.pragma('dart2js:noInline')
  static Icon getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Icon>(create);
  static Icon? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get codePoint => $_getSZ(0);
  @$pb.TagNumber(1)
  set codePoint($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCodePoint() => $_has(0);
  @$pb.TagNumber(1)
  void clearCodePoint() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get size => $_getN(1);
  @$pb.TagNumber(2)
  set size($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearSize() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get color => $_getSZ(2);
  @$pb.TagNumber(3)
  set color($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasColor() => $_has(2);
  @$pb.TagNumber(3)
  void clearColor() => $_clearField(3);
}

class Container extends $pb.GeneratedMessage {
  factory Container({
    $core.double? width,
    $core.double? height,
    $core.String? color,
    Border? border,
  }) {
    final result = create();
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    if (color != null) result.color = color;
    if (border != null) result.border = border;
    return result;
  }

  Container._();

  factory Container.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Container.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Container',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..a<$core.double>(1, _omitFieldNames ? '' : 'width', $pb.PbFieldType.OD)
    ..a<$core.double>(2, _omitFieldNames ? '' : 'height', $pb.PbFieldType.OD)
    ..aOS(3, _omitFieldNames ? '' : 'color')
    ..aOM<Border>(4, _omitFieldNames ? '' : 'border', subBuilder: Border.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Container clone() => Container()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Container copyWith(void Function(Container) updates) =>
      super.copyWith((message) => updates(message as Container)) as Container;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Container create() => Container._();
  @$core.override
  Container createEmptyInstance() => create();
  static $pb.PbList<Container> createRepeated() => $pb.PbList<Container>();
  @$core.pragma('dart2js:noInline')
  static Container getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Container>(create);
  static Container? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get width => $_getN(0);
  @$pb.TagNumber(1)
  set width($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWidth() => $_has(0);
  @$pb.TagNumber(1)
  void clearWidth() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get height => $_getN(1);
  @$pb.TagNumber(2)
  set height($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHeight() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeight() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get color => $_getSZ(2);
  @$pb.TagNumber(3)
  set color($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasColor() => $_has(2);
  @$pb.TagNumber(3)
  void clearColor() => $_clearField(3);

  @$pb.TagNumber(4)
  Border get border => $_getN(3);
  @$pb.TagNumber(4)
  set border(Border value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasBorder() => $_has(3);
  @$pb.TagNumber(4)
  void clearBorder() => $_clearField(4);
  @$pb.TagNumber(4)
  Border ensureBorder() => $_ensure(3);
}

class Center extends $pb.GeneratedMessage {
  factory Center() => create();

  Center._();

  factory Center.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Center.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Center',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Center clone() => Center()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Center copyWith(void Function(Center) updates) =>
      super.copyWith((message) => updates(message as Center)) as Center;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Center create() => Center._();
  @$core.override
  Center createEmptyInstance() => create();
  static $pb.PbList<Center> createRepeated() => $pb.PbList<Center>();
  @$core.pragma('dart2js:noInline')
  static Center getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Center>(create);
  static Center? _defaultInstance;
}

class Padding extends $pb.GeneratedMessage {
  factory Padding({
    EdgeInsets? insets,
  }) {
    final result = create();
    if (insets != null) result.insets = insets;
    return result;
  }

  Padding._();

  factory Padding.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Padding.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Padding',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..aOM<EdgeInsets>(1, _omitFieldNames ? '' : 'insets',
        subBuilder: EdgeInsets.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Padding clone() => Padding()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Padding copyWith(void Function(Padding) updates) =>
      super.copyWith((message) => updates(message as Padding)) as Padding;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Padding create() => Padding._();
  @$core.override
  Padding createEmptyInstance() => create();
  static $pb.PbList<Padding> createRepeated() => $pb.PbList<Padding>();
  @$core.pragma('dart2js:noInline')
  static Padding getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Padding>(create);
  static Padding? _defaultInstance;

  @$pb.TagNumber(1)
  EdgeInsets get insets => $_getN(0);
  @$pb.TagNumber(1)
  set insets(EdgeInsets value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInsets() => $_has(0);
  @$pb.TagNumber(1)
  void clearInsets() => $_clearField(1);
  @$pb.TagNumber(1)
  EdgeInsets ensureInsets() => $_ensure(0);
}

class StatefulContainer extends $pb.GeneratedMessage {
  factory StatefulContainer({
    $core.Iterable<$2.Value>? values,
  }) {
    final result = create();
    if (values != null) result.values.addAll(values);
    return result;
  }

  StatefulContainer._();

  factory StatefulContainer.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory StatefulContainer.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatefulContainer',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..pc<$2.Value>(1, _omitFieldNames ? '' : 'values', $pb.PbFieldType.PM,
        subBuilder: $2.Value.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatefulContainer clone() => StatefulContainer()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatefulContainer copyWith(void Function(StatefulContainer) updates) =>
      super.copyWith((message) => updates(message as StatefulContainer))
          as StatefulContainer;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StatefulContainer create() => StatefulContainer._();
  @$core.override
  StatefulContainer createEmptyInstance() => create();
  static $pb.PbList<StatefulContainer> createRepeated() =>
      $pb.PbList<StatefulContainer>();
  @$core.pragma('dart2js:noInline')
  static StatefulContainer getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatefulContainer>(create);
  static StatefulContainer? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$2.Value> get values => $_getList(0);
}

class Column extends $pb.GeneratedMessage {
  factory Column({
    MainAxisAlignment? mainAxisAlignment,
    CrossAxisAlignment? crossAxisAlignment,
  }) {
    final result = create();
    if (mainAxisAlignment != null) result.mainAxisAlignment = mainAxisAlignment;
    if (crossAxisAlignment != null)
      result.crossAxisAlignment = crossAxisAlignment;
    return result;
  }

  Column._();

  factory Column.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Column.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Column',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..e<MainAxisAlignment>(
        1, _omitFieldNames ? '' : 'mainAxisAlignment', $pb.PbFieldType.OE,
        defaultOrMaker: MainAxisAlignment.MAIN_AXIS_ALIGNMENT_START,
        valueOf: MainAxisAlignment.valueOf,
        enumValues: MainAxisAlignment.values)
    ..e<CrossAxisAlignment>(
        2, _omitFieldNames ? '' : 'crossAxisAlignment', $pb.PbFieldType.OE,
        defaultOrMaker: CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
        valueOf: CrossAxisAlignment.valueOf,
        enumValues: CrossAxisAlignment.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Column clone() => Column()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Column copyWith(void Function(Column) updates) =>
      super.copyWith((message) => updates(message as Column)) as Column;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Column create() => Column._();
  @$core.override
  Column createEmptyInstance() => create();
  static $pb.PbList<Column> createRepeated() => $pb.PbList<Column>();
  @$core.pragma('dart2js:noInline')
  static Column getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Column>(create);
  static Column? _defaultInstance;

  @$pb.TagNumber(1)
  MainAxisAlignment get mainAxisAlignment => $_getN(0);
  @$pb.TagNumber(1)
  set mainAxisAlignment(MainAxisAlignment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMainAxisAlignment() => $_has(0);
  @$pb.TagNumber(1)
  void clearMainAxisAlignment() => $_clearField(1);

  @$pb.TagNumber(2)
  CrossAxisAlignment get crossAxisAlignment => $_getN(1);
  @$pb.TagNumber(2)
  set crossAxisAlignment(CrossAxisAlignment value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCrossAxisAlignment() => $_has(1);
  @$pb.TagNumber(2)
  void clearCrossAxisAlignment() => $_clearField(2);
}

class Row extends $pb.GeneratedMessage {
  factory Row({
    MainAxisAlignment? mainAxisAlignment,
    CrossAxisAlignment? crossAxisAlignment,
  }) {
    final result = create();
    if (mainAxisAlignment != null) result.mainAxisAlignment = mainAxisAlignment;
    if (crossAxisAlignment != null)
      result.crossAxisAlignment = crossAxisAlignment;
    return result;
  }

  Row._();

  factory Row.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Row.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Row',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..e<MainAxisAlignment>(
        1, _omitFieldNames ? '' : 'mainAxisAlignment', $pb.PbFieldType.OE,
        defaultOrMaker: MainAxisAlignment.MAIN_AXIS_ALIGNMENT_START,
        valueOf: MainAxisAlignment.valueOf,
        enumValues: MainAxisAlignment.values)
    ..e<CrossAxisAlignment>(
        2, _omitFieldNames ? '' : 'crossAxisAlignment', $pb.PbFieldType.OE,
        defaultOrMaker: CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
        valueOf: CrossAxisAlignment.valueOf,
        enumValues: CrossAxisAlignment.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Row clone() => Row()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Row copyWith(void Function(Row) updates) =>
      super.copyWith((message) => updates(message as Row)) as Row;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Row create() => Row._();
  @$core.override
  Row createEmptyInstance() => create();
  static $pb.PbList<Row> createRepeated() => $pb.PbList<Row>();
  @$core.pragma('dart2js:noInline')
  static Row getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Row>(create);
  static Row? _defaultInstance;

  @$pb.TagNumber(1)
  MainAxisAlignment get mainAxisAlignment => $_getN(0);
  @$pb.TagNumber(1)
  set mainAxisAlignment(MainAxisAlignment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMainAxisAlignment() => $_has(0);
  @$pb.TagNumber(1)
  void clearMainAxisAlignment() => $_clearField(1);

  @$pb.TagNumber(2)
  CrossAxisAlignment get crossAxisAlignment => $_getN(1);
  @$pb.TagNumber(2)
  set crossAxisAlignment(CrossAxisAlignment value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCrossAxisAlignment() => $_has(1);
  @$pb.TagNumber(2)
  void clearCrossAxisAlignment() => $_clearField(2);
}

class Stack extends $pb.GeneratedMessage {
  factory Stack({
    StackAlignment? alignment,
  }) {
    final result = create();
    if (alignment != null) result.alignment = alignment;
    return result;
  }

  Stack._();

  factory Stack.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Stack.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Stack',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..e<StackAlignment>(
        1, _omitFieldNames ? '' : 'alignment', $pb.PbFieldType.OE,
        defaultOrMaker: StackAlignment.STACK_ALIGNMENT_TOP_LEFT,
        valueOf: StackAlignment.valueOf,
        enumValues: StackAlignment.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Stack clone() => Stack()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Stack copyWith(void Function(Stack) updates) =>
      super.copyWith((message) => updates(message as Stack)) as Stack;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Stack create() => Stack._();
  @$core.override
  Stack createEmptyInstance() => create();
  static $pb.PbList<Stack> createRepeated() => $pb.PbList<Stack>();
  @$core.pragma('dart2js:noInline')
  static Stack getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Stack>(create);
  static Stack? _defaultInstance;

  @$pb.TagNumber(1)
  StackAlignment get alignment => $_getN(0);
  @$pb.TagNumber(1)
  set alignment(StackAlignment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAlignment() => $_has(0);
  @$pb.TagNumber(1)
  void clearAlignment() => $_clearField(1);
}

class EdgeInsets extends $pb.GeneratedMessage {
  factory EdgeInsets({
    $core.double? left,
    $core.double? top,
    $core.double? right,
    $core.double? bottom,
  }) {
    final result = create();
    if (left != null) result.left = left;
    if (top != null) result.top = top;
    if (right != null) result.right = right;
    if (bottom != null) result.bottom = bottom;
    return result;
  }

  EdgeInsets._();

  factory EdgeInsets.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory EdgeInsets.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EdgeInsets',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..a<$core.double>(1, _omitFieldNames ? '' : 'left', $pb.PbFieldType.OD)
    ..a<$core.double>(2, _omitFieldNames ? '' : 'top', $pb.PbFieldType.OD)
    ..a<$core.double>(3, _omitFieldNames ? '' : 'right', $pb.PbFieldType.OD)
    ..a<$core.double>(4, _omitFieldNames ? '' : 'bottom', $pb.PbFieldType.OD)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EdgeInsets clone() => EdgeInsets()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EdgeInsets copyWith(void Function(EdgeInsets) updates) =>
      super.copyWith((message) => updates(message as EdgeInsets)) as EdgeInsets;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EdgeInsets create() => EdgeInsets._();
  @$core.override
  EdgeInsets createEmptyInstance() => create();
  static $pb.PbList<EdgeInsets> createRepeated() => $pb.PbList<EdgeInsets>();
  @$core.pragma('dart2js:noInline')
  static EdgeInsets getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EdgeInsets>(create);
  static EdgeInsets? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get left => $_getN(0);
  @$pb.TagNumber(1)
  set left($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLeft() => $_has(0);
  @$pb.TagNumber(1)
  void clearLeft() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get top => $_getN(1);
  @$pb.TagNumber(2)
  set top($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTop() => $_has(1);
  @$pb.TagNumber(2)
  void clearTop() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get right => $_getN(2);
  @$pb.TagNumber(3)
  set right($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRight() => $_has(2);
  @$pb.TagNumber(3)
  void clearRight() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get bottom => $_getN(3);
  @$pb.TagNumber(4)
  set bottom($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBottom() => $_has(3);
  @$pb.TagNumber(4)
  void clearBottom() => $_clearField(4);
}

class Border extends $pb.GeneratedMessage {
  factory Border({
    $core.String? color,
    $core.double? width,
    BorderStyle? style,
  }) {
    final result = create();
    if (color != null) result.color = color;
    if (width != null) result.width = width;
    if (style != null) result.style = style;
    return result;
  }

  Border._();

  factory Border.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Border.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Border',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'color')
    ..a<$core.double>(2, _omitFieldNames ? '' : 'width', $pb.PbFieldType.OD)
    ..e<BorderStyle>(3, _omitFieldNames ? '' : 'style', $pb.PbFieldType.OE,
        defaultOrMaker: BorderStyle.BORDER_STYLE_NONE,
        valueOf: BorderStyle.valueOf,
        enumValues: BorderStyle.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Border clone() => Border()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Border copyWith(void Function(Border) updates) =>
      super.copyWith((message) => updates(message as Border)) as Border;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Border create() => Border._();
  @$core.override
  Border createEmptyInstance() => create();
  static $pb.PbList<Border> createRepeated() => $pb.PbList<Border>();
  @$core.pragma('dart2js:noInline')
  static Border getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Border>(create);
  static Border? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get color => $_getSZ(0);
  @$pb.TagNumber(1)
  set color($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasColor() => $_has(0);
  @$pb.TagNumber(1)
  void clearColor() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get width => $_getN(1);
  @$pb.TagNumber(2)
  set width($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWidth() => $_has(1);
  @$pb.TagNumber(2)
  void clearWidth() => $_clearField(2);

  @$pb.TagNumber(3)
  BorderStyle get style => $_getN(2);
  @$pb.TagNumber(3)
  set style(BorderStyle value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasStyle() => $_has(2);
  @$pb.TagNumber(3)
  void clearStyle() => $_clearField(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
