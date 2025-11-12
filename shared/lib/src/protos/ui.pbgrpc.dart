// This is a generated file - do not edit.
//
// Generated from ui.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'action.pb.dart' as $0;
import 'ui.pb.dart' as $1;

export 'ui.pb.dart';

@$pb.GrpcServiceName('ui.BduiService')
class BduiServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  BduiServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$1.Widget> performAction(
    $0.RemoteAction request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$performAction, request, options: options);
  }

  // method descriptors

  static final _$performAction = $grpc.ClientMethod<$0.RemoteAction, $1.Widget>(
      '/ui.BduiService/PerformAction',
      ($0.RemoteAction value) => value.writeToBuffer(),
      $1.Widget.fromBuffer);
}

@$pb.GrpcServiceName('ui.BduiService')
abstract class BduiServiceBase extends $grpc.Service {
  $core.String get $name => 'ui.BduiService';

  BduiServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.RemoteAction, $1.Widget>(
        'PerformAction',
        performAction_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.RemoteAction.fromBuffer(value),
        ($1.Widget value) => value.writeToBuffer()));
  }

  $async.Future<$1.Widget> performAction_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.RemoteAction> $request) async {
    return performAction($call, await $request);
  }

  $async.Future<$1.Widget> performAction(
      $grpc.ServiceCall call, $0.RemoteAction request);
}
