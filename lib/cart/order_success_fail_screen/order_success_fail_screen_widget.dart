import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'order_success_fail_screen_model.dart';
export 'order_success_fail_screen_model.dart';

class OrderSuccessFailScreenWidget extends StatefulWidget {
  const OrderSuccessFailScreenWidget({
    super.key,
    required this.groupID,
    required this.isLuckyDrawEnable,
  });

  final String? groupID;
  final bool? isLuckyDrawEnable;

  static String routeName = 'OrderSuccessFailScreen';
  static String routePath = '/orderSuccessFailScreen';

  @override
  State<OrderSuccessFailScreenWidget> createState() =>
      _OrderSuccessFailScreenWidgetState();
}

class _OrderSuccessFailScreenWidgetState
    extends State<OrderSuccessFailScreenWidget> {
  late OrderSuccessFailScreenModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();



@override
void initState() {
  super.initState();

  _model = createModel(
    context,
    () => OrderSuccessFailScreenModel(),
  );

  logFirebaseEvent(
    'screen_view',
    parameters: {
      'screen_name': 'OrderSuccessFailScreen',
    },
  );

  // Start loading after the first frame.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    _reloadPage();
  });
}

Future<void> _reloadPage() async {
  if (!mounted) return;

  // 1. Show loader immediately.
  safeSetState(() {
    _model.isLoadingIndicator = true;
  });

  // 2. Keep loader visible for 2 seconds.
  await Future.delayed(const Duration(seconds: 2));

  if (!mounted) return;

  try {
    // 3. Call API after the delay.
    if (widget.isLuckyDrawEnable == true) {
      logFirebaseEvent(
        'OrderSuccessFailScreen_backend_call',
      );

      _model.apiResultLuckyDraw =
          await QuickartGroup.generateluckyidCall.call(
        userID: FFAppState().userID,
        groupID: widget.groupID,
      );

      if (!mounted) return;

      final response = _model.apiResultLuckyDraw?.jsonBody ?? '';

      if (_model.apiResultLuckyDraw?.succeeded == true &&
          QuickartGroup.generateluckyidCall.status(response) == '1') {

        _model.luckyID =
            QuickartGroup.generateluckyidCall.luckyID(response);

        _model.luckyMessage =
            QuickartGroup.generateluckyidCall.luckyMessage(response);

        _model.campainText = getJsonField(
          response,
          r'''$.data.lucky_date_message''',
        ).toString();

      } else {
        final message =
            QuickartGroup.generateluckyidCall.message(response) ??
                'Unable to generate lucky draw ID. Please try again.';

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            duration: const Duration(seconds: 4),
            backgroundColor: FFAppConstants.greyF4F6F4,
          ),
        );
      }
    }

  } catch (e, stackTrace) {
    debugPrint('OrderSuccessFailScreen Error: $e');
    debugPrintStack(stackTrace: stackTrace);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Something went wrong: $e'),
        ),
      );
    }

  } finally {
    // 4. Hide loader after API processing.
    if (mounted) {
      safeSetState(() {
        _model.isLoadingIndicator = false;
      });
    }
  }

  // 5. Request app review after processing.
  if (mounted) {
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      await actions.requestAppReview();
    }
  }
}


//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => OrderSuccessFailScreenModel());
//  print("G1---->splash load-1---->${DateTime.now()}");
//     logFirebaseEvent('screen_view',
//         parameters: {'screen_name': 'OrderSuccessFailScreen'});
//         _reloadPage();
// }
// //Page Load setup...G1
//   void _reloadPage() {
//     setState(() {
//           // On page load action.
//     SchedulerBinding.instance.addPostFrameCallback((_) async {
//       logFirebaseEvent('ORDER_SUCCESS_FAIL_SCREEN_OrderSuccessFa');
//       logFirebaseEvent('OrderSuccessFailScreen_update_page_state');
//       _model.isLoadingIndicator = true;
//       safeSetState(() {});
//        print("G1---->splash load-0---->${DateTime.now()}");
//           await Future.delayed(const Duration(seconds: 2));
//      print("G1---->splash load-2---->${DateTime.now()}");
//       if (widget!.isLuckyDrawEnable == true) {
//          print("G1---->splash load-3---->${DateTime.now()}");
//         logFirebaseEvent('OrderSuccessFailScreen_backend_call');
//         _model.apiResultLuckyDraw =
//             await QuickartGroup.generateluckyidCall.call(
//           userID: FFAppState().userID,
//           groupID: widget!.groupID,
//         );

//         if ((_model.apiResultLuckyDraw?.succeeded ?? true)) {
//           if (QuickartGroup.generateluckyidCall.status(
//                 (_model.apiResultLuckyDraw?.jsonBody ?? ''),
//               ) ==
//               '1') {
//             logFirebaseEvent('OrderSuccessFailScreen_update_page_state');
//             _model.isLoadingIndicator = false;
//             safeSetState(() {});
//             logFirebaseEvent('OrderSuccessFailScreen_update_page_state');
//             _model.luckyID = QuickartGroup.generateluckyidCall.luckyID(
//               (_model.apiResultLuckyDraw?.jsonBody ?? ''),
//             );
//             _model.luckyMessage =
//                 QuickartGroup.generateluckyidCall.luckyMessage(
//               (_model.apiResultLuckyDraw?.jsonBody ?? ''),
//             );
//             _model.campainText = getJsonField(
//               (_model.apiResultLuckyDraw?.jsonBody ?? ''),
//               r'''$.data.lucky_date_message''',
//             ).toString();
//             safeSetState(() {});
//           } else {
//             logFirebaseEvent('OrderSuccessFailScreen_update_page_state');
//             _model.isLoadingIndicator = false;
//             safeSetState(() {});
//             logFirebaseEvent('OrderSuccessFailScreen_show_snack_bar');
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(
//                   QuickartGroup.generateluckyidCall.message(
//                     (_model.apiResultLuckyDraw?.jsonBody ?? ''),
//                   )!,
//                   style: TextStyle(
//                     color: FlutterFlowTheme.of(context).primaryText,
//                   ),
//                 ),
//                 duration: Duration(milliseconds: 4000),
//                 backgroundColor: FFAppConstants.greyF4F6F4,
//               ),
//             );
//           }
//         } else {
//           logFirebaseEvent('OrderSuccessFailScreen_update_page_state');
//           _model.isLoadingIndicator = false;
//           safeSetState(() {});
//           logFirebaseEvent('OrderSuccessFailScreen_show_snack_bar');
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(
//                 QuickartGroup.generateluckyidCall.message(
//                   (_model.apiResultLuckyDraw?.jsonBody ?? ''),
//                 )!,
//                 style: TextStyle(
//                   color: FlutterFlowTheme.of(context).primaryText,
//                 ),
//               ),
//               duration: Duration(milliseconds: 4000),
//               backgroundColor: FFAppConstants.greyF4F6F4,
//             ),
//           );
//         }
//       } else {
//         logFirebaseEvent('OrderSuccessFailScreen_update_page_state');
//         _model.isLoadingIndicator = false;
//         safeSetState(() {});
//       }

//       logFirebaseEvent('OrderSuccessFailScreen_wait__delay');
//       await Future.delayed(
//         Duration(
//           milliseconds: 1000,
//         ),
//       );
//       logFirebaseEvent('OrderSuccessFailScreen_custom_action');
//       await actions.requestAppReview();
//     });


//     WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  
//     });
//   }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: PopScope(
        canPop: false,
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: Colors.white,
          body: SafeArea(
            top: true,
            child: Stack(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    if ((widget!.isLuckyDrawEnable == true) &&
                        ((_model.apiResultLuckyDraw?.jsonBody ?? '') != null))
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Container(
                          width: 350.0,
                          decoration: BoxDecoration(
                            color: Colors.white,
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 40.0, 0.0, 0.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8.0),
                                    child: Image.asset(
                                      'assets/images/done.gif',
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      height: 180.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 20.0, 0.0, 0.0),
                                  child: Text(
                                    'Order Placed! You\'re In!',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.montserrat(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FFAppConstants.indigoColor,
                                          fontSize: 24.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 15.0, 0.0, 0.0),
                                  child: Text(
                                    _model.luckyMessage ?? "",
                                    textAlign: TextAlign.center,
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.montserrat(
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color:
                                              FFAppConstants.blackColor0A0A0A,
                                          fontSize: 13.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 10.0, 0.0, 0.0),
                                  child: Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.7,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFF8F1CD),
                                      borderRadius: BorderRadius.circular(15.0),
                                      border: Border.all(
                                        color: Color(0xFFEFE0A3),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.all(7.0),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            child: Image.asset(
                                              'assets/images/Gemini_Generated_Image_(2).png',
                                              width: 60.0,
                                              height: 40.0,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 5.0, 0.0, 0.0),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                (FFCrossAxisAlignment.start)
                                                    .flutterValue,
                                            textBaseline:
                                                TextBaseline.alphabetic,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 5.0),
                                                child: Text(
                                                  'Lucky Draw Entry',
                                                  textAlign: TextAlign.center,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts
                                                            .montserrat(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color: FFAppConstants
                                                            .blackColor0A0A0A,
                                                        fontSize: 14.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 5.0),
                                                child: Text(
                                                  _model.luckyID ?? "",
                                                  textAlign: TextAlign.center,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts
                                                            .montserrat(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color: FFAppConstants
                                                            .indigoColor,
                                                        fontSize: 19.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 10.0, 0.0, 0.0),
                                  child: Text(
                                    _model.campainText ?? "",
                                    textAlign: TextAlign.center,
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.montserrat(
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color:
                                              FFAppConstants.blackColor0A0A0A,
                                          fontSize: 13.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                if ((FFAppState().screenName == 'daily') &&
                                    (FFAppState().subCartTotalItem > 0))
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 15.0, 0.0, 0.0),
                                    child: Text(
                                      'You\'re almost done! Your Daily Cart is checked out. Complete your order by checking out your Subscription Cart.',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.montserrat(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color:
                                                FFAppConstants.blackColor666666,
                                            fontSize: 13.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                if ((FFAppState().screenName ==
                                        'subscription') &&
                                    (FFAppState().cartTotalCount > 0))
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 15.0, 0.0, 0.0),
                                    child: Text(
                                      'You\'re almost done! Your Subscription Cart is checked out. Complete your order by checking out your Daily Cart.',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.montserrat(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color:
                                                FFAppConstants.blackColor666666,
                                            fontSize: 13.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 40.0, 0.0, 0.0),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ORDER_SUCCESS_FAIL_SCREEN_Text_28rvin2v_');
                                      logFirebaseEvent('Text_custom_action');
                                      await actions.facebookEventClass(
                                        widget!.groupID!,
                                        '0',
                                        '0',
                                        0.0,
                                        0,
                                        0.0,
                                        'orderView',
                                        FFAppState().emptyJson,
                                        '0',
                                        FFAppState().userID,
                                        '0',
                                        '0',
                                        '0',
                                      );
                                      if (FFAppState().screenName == 'daily') {
                                        logFirebaseEvent('Text_navigate_to');

                                        context.goNamed(
                                            AllOrdersTABLISTWidget.routeName);

                                        logFirebaseEvent(
                                            'Text_update_app_state');
                                        FFAppState().screenName = 'daily';
                                        FFAppState().cartTotalCount = 0;
                                        FFAppState().cartSavingPrice = 0.0;
                                        FFAppState().cartTotalPrice = 0.0;
                                        FFAppState()
                                            .isDeliveryPartnerTipSelected = '0';
                                        FFAppState().couponDiscount = 0.0;
                                        FFAppState().couponCode = '';
                                        FFAppState().cardScreenNavigation = '';
                                        safeSetState(() {});
                                      } else {
                                        logFirebaseEvent('Text_navigate_to');

                                        context.goNamed(
                                            AllOrdersTABLISTWidget.routeName);

                                        logFirebaseEvent(
                                            'Text_update_app_state');
                                        FFAppState().backButtonOrder = true;
                                        FFAppState().screenName =
                                            'subscription';
                                        FFAppState().subCartTotalItem = 0;
                                        FFAppState().subCartTotalPrice = 0.0;
                                        FFAppState().subCartSavingAmount = 0.0;
                                        FFAppState().cardScreenNavigation =
                                            'subscriptionCart';
                                        safeSetState(() {});
                                      }
                                    },
                                    child: Text(
                                      'Track order',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.montserrat(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FFAppConstants.darkGreen,
                                            fontSize: 13.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        20.0, 20.0, 20.0, 0.0),
                                    child: FFButtonWidget(
                                      onPressed: () async {
                                        logFirebaseEvent(
                                            'ORDER_SUCCESS_FAIL_SCREEN_VIEW_MY_ENTRIE');
                                        logFirebaseEvent(
                                            'Button_google_analytics_event');
                                        logFirebaseEvent(
                                            'ContinueShoppingAnalytics');
                                        logFirebaseEvent(
                                            'Button_update_app_state');
                                        FFAppState().screenName = 'lucky';
                                        FFAppState().cartTotalCount = 0;
                                        FFAppState().cartSavingPrice = 0.0;
                                        FFAppState().cartTotalPrice = 0.0;
                                        FFAppState()
                                            .isDeliveryPartnerTipSelected = '0';
                                        FFAppState().couponDiscount = 0.0;
                                        FFAppState().couponCode = '';
                                        safeSetState(() {});
                                        logFirebaseEvent('Button_navigate_to');

                                        context.goNamed(
                                            LuckyDrawEntryScreenWidget
                                                .routeName);
                                      },
                                      text: 'View My Entries',
                                      options: FFButtonOptions(
                                        width: 190.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FFAppConstants.darkGreen,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.montserrat(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                              color: FFAppConstants.whiteColor,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                        elevation: 3.0,
                                        borderSide: BorderSide(
                                          color: Colors.transparent,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(18.0),
                                        hoverColor: FFAppConstants.indigoColor,
                                        hoverTextColor:
                                            FFAppConstants.whiteColor,
                                      ),
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        20.0, 20.0, 20.0, 0.0),
                                    child: FFButtonWidget(
                                      onPressed: () async {
                                        logFirebaseEvent(
                                            'ORDER_SUCCESS_FAIL_SCREEN_CONTINUE_SHOPP');
                                        logFirebaseEvent(
                                            'Button_google_analytics_event');
                                        logFirebaseEvent(
                                            'ContinueShoppingAnalytics');
                                        if ((FFAppState().screenName ==
                                                'daily') &&
                                            (FFAppState().subCartTotalItem >
                                                0)) {
                                          logFirebaseEvent(
                                              'Button_update_app_state');
                                          FFAppState().screenName = 'daily';
                                          FFAppState().cartTotalCount = 0;
                                          FFAppState().cartSavingPrice = 0.0;
                                          FFAppState().cartTotalPrice = 0.0;
                                          FFAppState()
                                                  .isDeliveryPartnerTipSelected =
                                              '0';
                                          FFAppState().couponDiscount = 0.0;
                                          FFAppState().couponCode = '';
                                          safeSetState(() {});
                                          logFirebaseEvent(
                                              'Button_navigate_to');

                                          context.goNamed(
                                              CartSubscriptionScreenWidget
                                                  .routeName);
                                        } else {
                                          logFirebaseEvent(
                                              'Button_update_app_state');
                                          FFAppState().backButtonOrder = true;
                                          FFAppState().screenName =
                                              'subscription';
                                          FFAppState().subCartTotalItem = 0;
                                          FFAppState().subCartTotalPrice = 0.0;
                                          FFAppState().subCartSavingAmount =
                                              0.0;
                                          safeSetState(() {});
                                          if ((FFAppState().screenName ==
                                                  'subscription') &&
                                              (FFAppState().cartTotalCount >
                                                  0)) {
                                            logFirebaseEvent(
                                                'Button_navigate_to');

                                            context.goNamed(
                                                DailyCartScreenWidget
                                                    .routeName);
                                          } else {
                                            logFirebaseEvent(
                                                'Button_navigate_to');

                                            context.pushNamed(
                                                DashboardScreenWidget
                                                    .routeName);
                                          }
                                        }
                                      },
                                      text: 'Continue Shopping',
                                      options: FFButtonOptions(
                                        width: 190.0,
                                        height: 35.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FFAppConstants.indigoColor,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.montserrat(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                              color: FFAppConstants.whiteColor,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                        elevation: 3.0,
                                        borderSide: BorderSide(
                                          color: Colors.transparent,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(18.0),
                                        hoverColor: FFAppConstants.indigoColor,
                                        hoverTextColor:
                                            FFAppConstants.whiteColor,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    if (widget!.isLuckyDrawEnable != true)
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 50.0, 0.0, 0.0),
                          child: Container(
                            width: 350.0,
                            height: 530.0,
                            decoration: BoxDecoration(
                              color: Colors.white,
                            ),
                            child: Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 20.0),
                                    child: Icon(
                                      Icons.check_circle_outlined,
                                      color: FFAppConstants.darkGreen,
                                      size: 100.0,
                                    ),
                                  ),
                                  Text(
                                    'Order Confirmed !',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.montserrat(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color:
                                              FFAppConstants.blackColor0A0A0A,
                                          fontSize: 24.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  if ((FFAppState().screenName == 'daily') &&
                                      (FFAppState().subCartTotalItem > 0))
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 30.0, 0.0, 0.0),
                                      child: Text(
                                        'You\'re almost done! Your Daily Cart is checked out. Complete your order by checking out your Subscription Cart.',
                                        textAlign: TextAlign.center,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.montserrat(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: FFAppConstants
                                                  .blackColor666666,
                                              fontSize: 13.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  if ((FFAppState().screenName ==
                                          'subscription') &&
                                      (FFAppState().cartTotalCount > 0))
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 30.0, 0.0, 0.0),
                                      child: Text(
                                        'You\'re almost done! Your Subscription Cart is checked out. Complete your order by checking out your Daily Cart.',
                                        textAlign: TextAlign.center,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.montserrat(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: FFAppConstants
                                                  .blackColor666666,
                                              fontSize: 13.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 30.0, 0.0, 0.0),
                                    child: Text(
                                      'You will receive your order on selected date.',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.montserrat(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color:
                                                FFAppConstants.blackColor666666,
                                            fontSize: 13.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 10.0, 0.0, 0.0),
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        logFirebaseEvent(
                                            'ORDER_SUCCESS_FAIL_SCREEN_Text_1mp9jir1_');
                                        logFirebaseEvent('Text_custom_action');
                                        await actions.facebookEventClass(
                                          widget!.groupID!,
                                          '0',
                                          '0',
                                          0.0,
                                          0,
                                          0.0,
                                          'orderView',
                                          FFAppState().emptyJson,
                                          '0',
                                          FFAppState().userID,
                                          '0',
                                          '0',
                                          '0',
                                        );
                                        if (FFAppState().screenName ==
                                            'daily') {
                                          logFirebaseEvent('Text_navigate_to');

                                          context.goNamed(
                                              AllOrdersTABLISTWidget.routeName);

                                          logFirebaseEvent(
                                              'Text_update_app_state');
                                          FFAppState().screenName = 'daily';
                                          FFAppState().cartTotalCount = 0;
                                          FFAppState().cartSavingPrice = 0.0;
                                          FFAppState().cartTotalPrice = 0.0;
                                          FFAppState()
                                                  .isDeliveryPartnerTipSelected =
                                              '0';
                                          FFAppState().couponDiscount = 0.0;
                                          FFAppState().couponCode = '';
                                          FFAppState().cardScreenNavigation =
                                              '';
                                          safeSetState(() {});
                                        } else {
                                          logFirebaseEvent('Text_navigate_to');

                                          context.goNamed(
                                              AllOrdersTABLISTWidget.routeName);

                                          logFirebaseEvent(
                                              'Text_update_app_state');
                                          FFAppState().backButtonOrder = true;
                                          FFAppState().screenName =
                                              'subscription';
                                          FFAppState().subCartTotalItem = 0;
                                          FFAppState().subCartTotalPrice = 0.0;
                                          FFAppState().subCartSavingAmount =
                                              0.0;
                                          FFAppState().cardScreenNavigation =
                                              'subscriptionCart';
                                          safeSetState(() {});
                                        }
                                      },
                                      child: Text(
                                        'Track order',
                                        textAlign: TextAlign.center,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.montserrat(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: FFAppConstants.darkGreen,
                                              fontSize: 13.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 20.0, 20.0, 0.0),
                                      child: FFButtonWidget(
                                        onPressed: () async {
                                          logFirebaseEvent(
                                              'ORDER_SUCCESS_FAIL_SCREEN_CONTINUE_SHOPP');
                                          logFirebaseEvent(
                                              'Button_google_analytics_event');
                                          logFirebaseEvent(
                                              'ContinueShoppingAnalytics');
                                          if ((FFAppState().screenName ==
                                                  'daily') &&
                                              (FFAppState().subCartTotalItem >
                                                  0)) {
                                            logFirebaseEvent(
                                                'Button_update_app_state');
                                            FFAppState().screenName = 'daily';
                                            FFAppState().cartTotalCount = 0;
                                            FFAppState().cartSavingPrice = 0.0;
                                            FFAppState().cartTotalPrice = 0.0;
                                            FFAppState()
                                                    .isDeliveryPartnerTipSelected =
                                                '0';
                                            FFAppState().couponDiscount = 0.0;
                                            FFAppState().couponCode = '';
                                            safeSetState(() {});
                                            logFirebaseEvent(
                                                'Button_navigate_to');

                                            context.goNamed(
                                                CartSubscriptionScreenWidget
                                                    .routeName);
                                          } else {
                                            logFirebaseEvent(
                                                'Button_update_app_state');
                                            FFAppState().backButtonOrder = true;
                                            FFAppState().screenName =
                                                'subscription';
                                            FFAppState().subCartTotalItem = 0;
                                            FFAppState().subCartTotalPrice =
                                                0.0;
                                            FFAppState().subCartSavingAmount =
                                                0.0;
                                            safeSetState(() {});
                                            if ((FFAppState().screenName ==
                                                    'subscription') &&
                                                (FFAppState().cartTotalCount >
                                                    0)) {
                                              logFirebaseEvent(
                                                  'Button_navigate_to');

                                              context.goNamed(
                                                  DailyCartScreenWidget
                                                      .routeName);
                                            } else {
                                              logFirebaseEvent(
                                                  'Button_navigate_to');

                                              context.pushNamed(
                                                  DashboardScreenWidget
                                                      .routeName);
                                            }
                                          }
                                        },
                                        text: 'Continue Shopping',
                                        options: FFButtonOptions(
                                          width: 190.0,
                                          height: 35.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: FFAppConstants.indigoColor,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                font: GoogleFonts.montserrat(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FFAppConstants.whiteColor,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                          elevation: 3.0,
                                          borderSide: BorderSide(
                                            color: Colors.transparent,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(18.0),
                                          hoverColor:
                                              FFAppConstants.indigoColor,
                                          hoverTextColor:
                                              FFAppConstants.whiteColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                if (_model.isLoadingIndicator == true)
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0x5114181B),
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Container(
                        width: 100.0,
                        height: 100.0,
                        decoration: BoxDecoration(),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            'assets/images/new_loader.gif',
                            width: 100.0,
                            height: 100.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
