// This is a generated file - do not edit.
//
// Generated from action.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'value.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

enum Action_Action { remote, setVar, notSet }

class Action extends $pb.GeneratedMessage {
  factory Action({
    RemoteAction? remote,
    SetVarAction? setVar,
  }) {
    final result = create();
    if (remote != null) result.remote = remote;
    if (setVar != null) result.setVar = setVar;
    return result;
  }

  Action._();

  factory Action.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Action.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Action_Action> _Action_ActionByTag = {
    1: Action_Action.remote,
    2: Action_Action.setVar,
    0: Action_Action.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Action',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..oo(0, [1, 2])
    ..aOM<RemoteAction>(1, _omitFieldNames ? '' : 'remote',
        subBuilder: RemoteAction.create)
    ..aOM<SetVarAction>(2, _omitFieldNames ? '' : 'setVar',
        subBuilder: SetVarAction.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Action clone() => Action()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Action copyWith(void Function(Action) updates) =>
      super.copyWith((message) => updates(message as Action)) as Action;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Action create() => Action._();
  @$core.override
  Action createEmptyInstance() => create();
  static $pb.PbList<Action> createRepeated() => $pb.PbList<Action>();
  @$core.pragma('dart2js:noInline')
  static Action getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Action>(create);
  static Action? _defaultInstance;

  Action_Action whichAction() => _Action_ActionByTag[$_whichOneof(0)]!;
  void clearAction() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  RemoteAction get remote => $_getN(0);
  @$pb.TagNumber(1)
  set remote(RemoteAction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRemote() => $_has(0);
  @$pb.TagNumber(1)
  void clearRemote() => $_clearField(1);
  @$pb.TagNumber(1)
  RemoteAction ensureRemote() => $_ensure(0);

  @$pb.TagNumber(2)
  SetVarAction get setVar => $_getN(1);
  @$pb.TagNumber(2)
  set setVar(SetVarAction value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSetVar() => $_has(1);
  @$pb.TagNumber(2)
  void clearSetVar() => $_clearField(2);
  @$pb.TagNumber(2)
  SetVarAction ensureSetVar() => $_ensure(1);
}

class RemoteAction extends $pb.GeneratedMessage {
  factory RemoteAction({
    $core.String? actionId,
    $core.String? payload,
  }) {
    final result = create();
    if (actionId != null) result.actionId = actionId;
    if (payload != null) result.payload = payload;
    return result;
  }

  RemoteAction._();

  factory RemoteAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RemoteAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoteAction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'actionId')
    ..aOS(2, _omitFieldNames ? '' : 'payload')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoteAction clone() => RemoteAction()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoteAction copyWith(void Function(RemoteAction) updates) =>
      super.copyWith((message) => updates(message as RemoteAction))
          as RemoteAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RemoteAction create() => RemoteAction._();
  @$core.override
  RemoteAction createEmptyInstance() => create();
  static $pb.PbList<RemoteAction> createRepeated() =>
      $pb.PbList<RemoteAction>();
  @$core.pragma('dart2js:noInline')
  static RemoteAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoteAction>(create);
  static RemoteAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get actionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set actionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasActionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearActionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get payload => $_getSZ(1);
  @$pb.TagNumber(2)
  set payload($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPayload() => $_has(1);
  @$pb.TagNumber(2)
  void clearPayload() => $_clearField(2);
}

class SetVarAction extends $pb.GeneratedMessage {
  factory SetVarAction({
    $core.String? targetVarId,
    $0.Value? value,
  }) {
    final result = create();
    if (targetVarId != null) result.targetVarId = targetVarId;
    if (value != null) result.value = value;
    return result;
  }

  SetVarAction._();

  factory SetVarAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetVarAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetVarAction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ui'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'targetVarId')
    ..aOM<$0.Value>(2, _omitFieldNames ? '' : 'value',
        subBuilder: $0.Value.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetVarAction clone() => SetVarAction()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetVarAction copyWith(void Function(SetVarAction) updates) =>
      super.copyWith((message) => updates(message as SetVarAction))
          as SetVarAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetVarAction create() => SetVarAction._();
  @$core.override
  SetVarAction createEmptyInstance() => create();
  static $pb.PbList<SetVarAction> createRepeated() =>
      $pb.PbList<SetVarAction>();
  @$core.pragma('dart2js:noInline')
  static SetVarAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetVarAction>(create);
  static SetVarAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get targetVarId => $_getSZ(0);
  @$pb.TagNumber(1)
  set targetVarId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTargetVarId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTargetVarId() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.Value get value => $_getN(1);
  @$pb.TagNumber(2)
  set value($0.Value value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Value ensureValue() => $_ensure(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
