import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'order_success_fail_screen_widget.dart'
    show OrderSuccessFailScreenWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OrderSuccessFailScreenModel
    extends FlutterFlowModel<OrderSuccessFailScreenWidget> {
  ///  Local state fields for this page.

  String? luckyID;

  String? luckyMessage;

  String? campainText;

  bool isLoadingIndicator = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (generateluckyid)] action in OrderSuccessFailScreen widget.
  ApiCallResponse? apiResultLuckyDraw;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
