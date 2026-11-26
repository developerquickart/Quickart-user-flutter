import '/backend/api_requests/api_calls.dart';
import '/components/custom_alert_dailog/custom_alert_dailog_widget.dart';
import '/components/empty_data_two_line_component/empty_data_two_line_component_widget.dart';
import '/components/filter_bottom_sheet/filter_bottom_sheet_widget.dart';
import '/components/varient_botttom_sheet/varient_botttom_sheet_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/backend/schema/structs/index.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'featured_category_model.dart';
export 'featured_category_model.dart';

class FeaturedCategoryWidget extends StatefulWidget {
  const FeaturedCategoryWidget({
    super.key,
    this.title,
    this.id,
    this.utmSource,
    this.utmCampaign,
    this.utmNetwork,
    this.utmMedium,
    this.utmKeyword,
    this.utmPlacement,
  });

  final String? title;
  final String? id;
  final String? utmSource;
  final String? utmCampaign;
  final String? utmNetwork;
  final String? utmMedium;
  final String? utmKeyword;
  final String? utmPlacement;

  static String routeName = 'FeaturedCategory';
  static String routePath = '/featured-categories-product-list';

  @override
  State<FeaturedCategoryWidget> createState() => _FeaturedCategoryWidgetState();
}

class _FeaturedCategoryWidgetState extends State<FeaturedCategoryWidget>
    with WidgetsBindingObserver {
  late FeaturedCategoryModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FeaturedCategoryModel());

    WidgetsBinding.instance.addObserver(this);
    _reloadPage();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }

//Page Load bacome in foreground...G1
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // App has come back to foreground
      _reloadPage();
    }
  }

//Page Load setup...G1
  void _reloadPage() {
    setState(() {
      //Add initstate code
      logFirebaseEvent('screen_view',
          parameters: {'screen_name': 'FeaturedCategory'});
      // On page load action.
      SchedulerBinding.instance.addPostFrameCallback((_) async {
        logFirebaseEvent('FEATURED_CATEGORY_FeaturedCategory_ON_IN');
        if (widget!.id != null && widget!.id != '') {
          logFirebaseEvent('FeaturedCategory_backend_call');
          _model.apiResultSeo = await QuickartGroup.seosourceCall.call(
            utmSource: widget!.utmSource,
            utmcampaign: widget!.utmCampaign,
            utmnetwork: widget!.utmNetwork,
            utmmedium: widget!.utmNetwork,
            utmkeyword: FFAppState().utmKeyword,
            placement: widget!.utmPlacement,
            userid: FFAppState().userID,
            deviceid: FFAppState().deviceID,
            fcmtoken: FFAppState().fcmToken,
            platform: FFAppState().platform,
          );

          if ((_model.apiResultSeo?.succeeded ?? true)) {
            logFirebaseEvent('FeaturedCategory_wait__delay');
            await Future.delayed(
              Duration(
                milliseconds: 1000,
              ),
            );
            logFirebaseEvent('FeaturedCategory_update_app_state');
            FFAppState().catID = widget!.id == null || widget!.id == ''
                ? FFAppState().catID
                : widget!.id!;
            safeSetState(() {});
          } else {
            logFirebaseEvent('FeaturedCategory_show_snack_bar');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  getJsonField(
                    (_model.apiResultSeo?.jsonBody ?? ''),
                    r'''$.message''',
                  ).toString(),
                  style: GoogleFonts.montserrat(
                    color: FlutterFlowTheme.of(context).primaryText,
                    fontWeight: FontWeight.w500,
                    fontSize: 12.0,
                  ),
                ),
                duration: Duration(milliseconds: 1200),
                backgroundColor: FFAppConstants.NeutralBlack50Color,
              ),
            );
          }
        }
        logFirebaseEvent('FeaturedCategory_custom_action');
        await actions.facebookEventClass(
          widget!.id == null || widget!.id == ''
              ? FFAppState().catID
              : (_model.isSelectedCat == true
                  ? FFAppState().catID
                  : widget!.id!),
          widget!.title != null && widget!.title != ''
              ? ((String var1) {
                  return var1.replaceAll(RegExp('_'), ' ');
                }(widget!.title!))
              : FFAppState().categoryName,
          'feature category',
          0.0,
          0,
          0.0,
          'productList',
          FFAppState().emptyJson,
          'Feature category',
          FFAppState().userID,
          '0',
          '0',
          '0',
        );
      });

      WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
    });
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return FutureBuilder<ApiCallResponse>(
      future: (_model.apiRequestCompleter2 ??= Completer<ApiCallResponse>()
            ..complete(QuickartGroup.featuredCategoryCall.call(
              storedId: getJsonField(
                FFAppState().zoneInfo,
                r'''$.store_id''',
              ).toString(),
              fcatId: widget!.id == null || widget!.id == ''
                  ? FFAppState().catID
                  : (_model.isSelectedCat == true
                      ? FFAppState().catID
                      : widget!.id),
              userid: FFAppState().userID,
              byName: FFAppState().byName,
              minprice: FFAppState().minPrice,
              maxprice: FFAppState().maxPrice,
              minrating: FFAppState().minRating,
              maxrating: FFAppState().maxRating,
              sort: FFAppState().sort,
              sortName: FFAppState().sortName,
              sortPrice: () {
                if (_model.isFilterSelected == 1) {
                  return 'htol';
                } else if (_model.isFilterSelected == 2) {
                  return 'ltoh';
                } else {
                  return FFAppState().sortPrice;
                }
              }(),
              stock: FFAppState().stock,
              minDiscount: _model.isFilterSelected == 3
                  ? '0.0'
                  : FFAppState().minDiscount,
              maxDiscount: _model.isFilterSelected == 3
                  ? '99.99'
                  : FFAppState().maxDiscount,
              platform: isiOS ? 'ios' : 'android',
              zoneID: getJsonField(
                FFAppState().zoneInfo,
                r'''$.zone_id''',
              ).toString(),
            )))
          .future,
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FFAppConstants.whiteColor,
            body: Center(
              child: Image.asset(
                'assets/images/new_loader.gif',
                width: MediaQuery.sizeOf(context).width * 0.25,
                height: MediaQuery.sizeOf(context).height * 0.25,
              ),
            ),
          );
        }
        final featuredCategoryFeaturedCategoryResponse = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FFAppConstants.whiteColor,
            appBar: AppBar(
              backgroundColor: FFAppConstants.appBarColor,
              automaticallyImplyLeading: false,
              leading: FlutterFlowIconButton(
                borderColor: Colors.transparent,
                borderRadius: 30.0,
                borderWidth: 1.0,
                icon: Icon(
                  Icons.chevron_left,
                  color: FFAppConstants.appBarIconandTitleColor,
                  size: FFAppConstants.appBarIconFont.toDouble(),
                ),
                onPressed: () async {
                  logFirebaseEvent('FEATURED_CATEGORY_chevron_left_ICN_ON_TA');
                  if (FFAppState().categoryName != null &&
                      FFAppState().categoryName != '') {
                    logFirebaseEvent('IconButton_navigate_back');
                    context.safePop();
                    logFirebaseEvent('IconButton_update_app_state');
                    FFAppState().isCartShow = false;
                    safeSetState(() {});
                  } else {
                    if (FFAppState().isUserLogin == true) {
                      logFirebaseEvent('IconButton_navigate_to');

                      context.pushNamed(DashboardScreenWidget.routeName);

                      logFirebaseEvent('IconButton_update_app_state');
                      FFAppState().isCartShow = false;
                      safeSetState(() {});
                    } else {
                      logFirebaseEvent('IconButton_navigate_to');

                      context.pushNamed(QuickartsplashScreenWidget.routeName);
                    }
                  }
                },
              ),
              title: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    width: MediaQuery.sizeOf(context).width * 0.66,
                    decoration: BoxDecoration(),
                    child: Text(
                      '${widget!.title != null && widget!.title != '' ? ((String var1) {
                          return var1.replaceAll(RegExp('_'), ' ');
                        }(widget!.title!)) : FFAppState().categoryName} Category',
                      maxLines: 2,
                      style: FlutterFlowTheme.of(context)
                          .headlineMedium
                          .override(
                            font: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .fontStyle,
                            ),
                            color: FFAppConstants.blackColor0A0A0A,
                            fontSize: FFAppConstants.appBartitleFont.toDouble(),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontStyle,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 10.0, 0.0),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent(
                            'FEATURED_CATEGORY_Icon_jfl1lh2d_ON_TAP');
                        logFirebaseEvent('Icon_bottom_sheet');
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          enableDrag: false,
                          context: context,
                          builder: (context) {
                            return GestureDetector(
                              onTap: () {
                                FocusScope.of(context).unfocus();
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              child: Padding(
                                padding: MediaQuery.viewInsetsOf(context),
                                child: FilterBottomSheetWidget(
                                  isSelectedFilter: _model.isFilterSelected,
                                ),
                              ),
                            );
                          },
                        ).then((value) =>
                            safeSetState(() => _model.selectedFilter = value));

                        logFirebaseEvent('Icon_update_page_state');
                        _model.isFilterSelected = _model.selectedFilter!;
                        safeSetState(() {});
                        logFirebaseEvent('Icon_refresh_database_request');
                        safeSetState(() => _model.apiRequestCompleter2 = null);
                        await _model.waitForApiRequestCompleted2();

                        safeSetState(() {});
                      },
                      child: Icon(
                        Icons.filter_alt,
                        color: FFAppConstants.appBarIconandTitleColor,
                        size: 26.0,
                      ),
                    ),
                  ),
                ],
              ),
              actions: [],
              centerTitle: false,
              elevation: 2.0,
            ),
            body: SafeArea(
              top: true,
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  logFirebaseEvent('FEATURED_CATEGORY_Stack_crza9ws2_ON_TAP');
                  logFirebaseEvent('Stack_update_app_state');
                  FFAppState().isCartShow = false;
                  safeSetState(() {});
                },
                child: Stack(
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: 70.0,
                          height: MediaQuery.sizeOf(context).height * 1.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 5.0, 0.0, 0.0),
                            child: FutureBuilder<ApiCallResponse>(
                              future: (_model.apiRequestCompleter1 ??=
                                      Completer<ApiCallResponse>()
                                        ..complete(QuickartGroup
                                            .featurecategoryCall
                                            .call(
                                          zoneID: getJsonField(
                                            FFAppState().zoneInfo,
                                            r'''$.zone_id''',
                                          ).toString(),
                                        )))
                                  .future,
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 60.0,
                                      height: 60.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          Color(0xFF2E317E),
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                final listViewFeaturecategoryResponse =
                                    snapshot.data!;

                                return Builder(
                                  builder: (context) {
                                    final featuredList =
                                        QuickartGroup.featurecategoryCall
                                                .data(
                                                  listViewFeaturecategoryResponse
                                                      .jsonBody,
                                                )
                                                ?.toList() ??
                                            [];

                                    return ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.vertical,
                                      itemCount: featuredList.length,
                                      itemBuilder:
                                          (context, featuredListIndex) {
                                        final featuredListItem =
                                            featuredList[featuredListIndex];
                                        return InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            logFirebaseEvent(
                                                'FEATURED_CATEGORY_Container_mwm40dyg_ON_');
                                            logFirebaseEvent(
                                                'Container_update_app_state');
                                            FFAppState().catID = getJsonField(
                                              featuredListItem,
                                              r'''$.id''',
                                            ).toString();
                                            FFAppState().categoryName =
                                                getJsonField(
                                              featuredListItem,
                                              r'''$.title''',
                                            ).toString();
                                            safeSetState(() {});
                                            logFirebaseEvent(
                                                'Container_update_page_state');
                                            _model.isSelectedCat = true;
                                            safeSetState(() {});
                                            logFirebaseEvent(
                                                'Container_custom_action');
                                            await actions.facebookEventClass(
                                              getJsonField(
                                                featuredListItem,
                                                r'''$.id''',
                                              ).toString(),
                                              getJsonField(
                                                featuredListItem,
                                                r'''$.title''',
                                              ).toString(),
                                              'feature category',
                                              0.0,
                                              0,
                                              0.0,
                                              'productList',
                                              FFAppState().emptyJson,
                                              'Feature category',
                                              FFAppState().userID,
                                              '0',
                                              '0',
                                              '0',
                                            );
                                            logFirebaseEvent(
                                                'Container_refresh_database_request');
                                            safeSetState(() => _model
                                                .apiRequestCompleter2 = null);
                                            await _model
                                                .waitForApiRequestCompleted2();
                                          },
                                          child: Container(
                                            width: 80.0,
                                            height: 93.0,
                                            decoration: BoxDecoration(
                                              color: FFAppConstants.whiteColor,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  10.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Container(
                                                        width: 60.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FFAppConstants
                                                              .whiteColor,
                                                        ),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Container(
                                                              width: 50.0,
                                                              height: 50.0,
                                                              clipBehavior: Clip
                                                                  .antiAlias,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              child:
                                                                  Image.network(
                                                                getJsonField(
                                                                  featuredListItem,
                                                                  r'''$.image''',
                                                                ).toString(),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          2.0,
                                                                          0.0,
                                                                          1.0),
                                                              child: Text(
                                                                getJsonField(
                                                                  featuredListItem,
                                                                  r'''$.title''',
                                                                ).toString(),
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .montserrat(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      fontSize:
                                                                          11.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: 6.0,
                                                      height: 80.0,
                                                      decoration: BoxDecoration(
                                                        color: FFAppState()
                                                                    .catID ==
                                                                getJsonField(
                                                                  featuredListItem,
                                                                  r'''$.id''',
                                                                ).toString()
                                                            ? FFAppConstants
                                                                .calculatorColor
                                                            : FFAppConstants
                                                                .whiteColor,
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                  18.0),
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  18.0),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 3.0, 0.0, 0.0),
                                                  child: Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.6,
                                                    height: 0.5,
                                                    decoration: BoxDecoration(
                                                      color: Color(0xFFB4B7BB),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                        Container(
                          width: MediaQuery.sizeOf(context).width * 0.79,
                          decoration: BoxDecoration(
                            color: FFAppConstants.whiteColor,
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 5.0, 0.0, 0.0),
                            child: Builder(
                              builder: (context) {
                                final productModel = getJsonField(
                                  featuredCategoryFeaturedCategoryResponse
                                      .jsonBody,
                                  r'''$.data''',
                                ).toList();
                                if (productModel.isEmpty) {
                                  return Center(
                                    child: EmptyDataTwoLineComponentWidget(
                                      title: FFAppState().productMsg,
                                      msg: ' ',
                                      isShop: 1,
                                    ),
                                  );
                                }

                                return RefreshIndicator(
                                  onRefresh: () async {
                                    logFirebaseEvent(
                                        'FEATURED_CATEGORY_GridView_m6i50efl_ON_P');
                                    logFirebaseEvent(
                                        'GridView_refresh_database_request');
                                    safeSetState(() =>
                                        _model.apiRequestCompleter2 = null);
                                    await _model.waitForApiRequestCompleted2();
                                  },
                                  child: GridView.builder(
                                    padding: EdgeInsets.fromLTRB(
                                      0,
                                      0,
                                      0,
                                      FFAppState().isCartShow == true
                                          ? 90.0
                                          : 5.0,
                                    ),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      crossAxisSpacing: 5.0,
                                      mainAxisSpacing: 5.0,
                                      childAspectRatio: 0.64,
                                    ),
                                    scrollDirection: Axis.vertical,
                                    itemCount: productModel.length,
                                    itemBuilder: (context, productModelIndex) {
                                      final productModelItem =
                                          productModel[productModelIndex];
                                      return InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          logFirebaseEvent(
                                              'FEATURED_CATEGORY_Container_0my5jdjq_ON_');
                                          logFirebaseEvent(
                                              'Container_navigate_to');

                                          context.pushNamed(
                                              ProductDetailsScreenWidget
                                                  .routeName);

                                          logFirebaseEvent(
                                              'Container_update_app_state');
                                          FFAppState().productID = getJsonField(
                                            productModelItem,
                                            r'''$.product_id''',
                                          ).toString();
                                          FFAppState().storeID =
                                              FFAppState().storeID;
                                          FFAppState().userID =
                                              FFAppState().userID;
                                          FFAppState().productName =
                                              getJsonField(
                                            productModelItem,
                                            r'''$.product_name''',
                                          ).toString();
                                          safeSetState(() {});
                                          logFirebaseEvent(
                                              'Container_custom_action');
                                          await actions.facebookEventClass(
                                            getJsonField(
                                              productModelItem,
                                              r'''$.product_id''',
                                            ).toString(),
                                            getJsonField(
                                              productModelItem,
                                              r'''$.product_name''',
                                            ).toString(),
                                            'product detail',
                                            getJsonField(
                                              productModelItem,
                                              r'''$.price''',
                                            ),
                                            0,
                                            getJsonField(
                                              productModelItem,
                                              r'''$.mrp''',
                                            ),
                                            'productdetail',
                                            FFAppState().emptyJson,
                                            ' ',
                                            ' ',
                                            ' ',
                                            ' ',
                                            ' ',
                                          );
                                          logFirebaseEvent(
                                              'Container_google_analytics_event');
                                          logFirebaseEvent(
                                              'ProductModelWidgetClickAnalytics');
                                        },
                                        child: Container(
                                          width: 140.0,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            border: Border.all(
                                              color: FFAppConstants.borderColor,
                                              width: 0.5,
                                            ),
                                          ),
                                          child: Stack(
                                            children: [
                                              Column(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        1.0,
                                                    child: Stack(
                                                      children: [
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  -0.16, -0.9),
                                                          child: Container(
                                                            width: isiOS
                                                                ? ((MediaQuery.sizeOf(context)
                                                                            .width -
                                                                        95) /
                                                                    2)
                                                                : ((MediaQuery.sizeOf(context)
                                                                            .width -
                                                                        82) /
                                                                    2),
                                                            height:
                                                                valueOrDefault<
                                                                    double>(
                                                              (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width -
                                                                      95) /
                                                                  2,
                                                              140.0,
                                                            ),
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FFAppConstants
                                                                  .productBgClr,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                topLeft: Radius
                                                                    .circular(
                                                                        8.0),
                                                                topRight: Radius
                                                                    .circular(
                                                                        8.0),
                                                              ),
                                                            ),
                                                            child: ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                topLeft: Radius
                                                                    .circular(
                                                                        8.0),
                                                                topRight: Radius
                                                                    .circular(
                                                                        8.0),
                                                              ),
                                                              child:
                                                                  Image.network(
                                                                getJsonField(
                                                                  productModelItem,
                                                                  r'''$.product_image''',
                                                                ).toString(),
                                                                width: MediaQuery.sizeOf(
                                                                            context)
                                                                        .width *
                                                                    1.0,
                                                                height: MediaQuery.sizeOf(
                                                                            context)
                                                                        .height *
                                                                    1.0,
                                                                fit: BoxFit
                                                                    .contain,
                                                                errorBuilder: (context,
                                                                        error,
                                                                        stackTrace) =>
                                                                    Image.asset(
                                                                  'assets/images/error_image.png',
                                                                  width: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width *
                                                                      1.0,
                                                                  height: MediaQuery.sizeOf(
                                                                              context)
                                                                          .height *
                                                                      1.0,
                                                                  fit: BoxFit
                                                                      .contain,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        if ((FFAppConstants
                                                                    .quickAvailability ==
                                                                getJsonField(
                                                                  productModelItem,
                                                                  r'''$.availability''',
                                                                ).toString()) ||
                                                            (FFAppConstants
                                                                    .allAvailability ==
                                                                getJsonField(
                                                                  productModelItem,
                                                                  r'''$.availability''',
                                                                ).toString()))
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    1.0, 1.0),
                                                            child: Padding(
                                                              padding: EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      valueOrDefault<
                                                                          double>(
                                                                        (MediaQuery.sizeOf(context).width -
                                                                                160) /
                                                                            2,
                                                                        0.0,
                                                                      ),
                                                                      5.0,
                                                                      5.0),
                                                              child: Builder(
                                                                builder:
                                                                    (context) {
                                                                  if (FFAppState()
                                                                          .qtyZeroCheck ==
                                                                      getJsonField(
                                                                        productModelItem,
                                                                        r'''$.cart_qty''',
                                                                      )) {
                                                                    return Visibility(
                                                                      visible: functions
                                                                              .checkVariantsWithStock(getJsonField(
                                                                            productModelItem,
                                                                            r'''$.varients''',
                                                                          )) ==
                                                                          true,
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            5.0,
                                                                            0.0),
                                                                        child:
                                                                            Container(
                                                                          width:
                                                                              50.0,
                                                                          height:
                                                                              25.0,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                FFAppConstants.calculatorColor,
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          child:
                                                                              Align(
                                                                            alignment:
                                                                                AlignmentDirectional(0.0, 0.0),
                                                                            child:
                                                                                FFButtonWidget(
                                                                              onPressed: () async {
                                                                                logFirebaseEvent('FEATURED_CATEGORY_PAGE_ADD_BTN_ON_TAP');
                                                                                if (functions.checkVariantFeatureCondition(productModelItem) == true) {
                                                                                  logFirebaseEvent('Button_bottom_sheet');
                                                                                  await showModalBottomSheet(
                                                                                    isScrollControlled: true,
                                                                                    backgroundColor: Colors.transparent,
                                                                                    useSafeArea: true,
                                                                                    context: context,
                                                                                    builder: (context) {
                                                                                      return GestureDetector(
                                                                                        onTap: () {
                                                                                          FocusScope.of(context).unfocus();
                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                        },
                                                                                        child: Padding(
                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                          child: VarientBotttomSheetWidget(
                                                                                            productModel: productModelItem,
                                                                                            cartType: 'daily',
                                                                                          ),
                                                                                        ),
                                                                                      );
                                                                                    },
                                                                                  ).then((value) => safeSetState(() {}));
                                                                                } else {
                                                                                  logFirebaseEvent('Button_custom_action');
                                                                                  _model.internetcheck = await actions.checkInternetConnection();
                                                                                  if (_model.internetcheck == true) {
                                                                                    logFirebaseEvent('Button_haptic_feedback');
                                                                                    HapticFeedback.mediumImpact();
                                                                                    logFirebaseEvent('Button_backend_call');
                                                                                    _model.cartAdd = await QuickartGroup.addToCartCall.call(
                                                                                      userid: FFAppState().userID,
                                                                                      qty: '1',
                                                                                      storeid: getJsonField(
                                                                                        FFAppState().zoneInfo,
                                                                                        r'''$.store_id''',
                                                                                      ).toString(),
                                                                                      varientid: getJsonField(
                                                                                        productModelItem,
                                                                                        r'''$.varient_id''',
                                                                                      ).toString(),
                                                                                      deviceid: FFAppState().deviceID,
                                                                                      itemPrice: getJsonField(
                                                                                        productModelItem,
                                                                                        r'''$.price''',
                                                                                      ).toString(),
                                                                                      itemName: getJsonField(
                                                                                        productModelItem,
                                                                                        r'''$.product_name''',
                                                                                      ).toString(),
                                                                                      platform: isiOS ? 'ios' : 'android',
                                                                                      zoneID: getJsonField(
                                                                                        FFAppState().zoneInfo,
                                                                                        r'''$.zone_id''',
                                                                                      ).toString(),
                                                                                    );

                                                                                    if ((_model.cartAdd?.succeeded ?? true)) {
                                                                                      if (FFAppConstants.checkStatus ==
                                                                                          getJsonField(
                                                                                            (_model.cartAdd?.jsonBody ?? ''),
                                                                                            r'''$.status''',
                                                                                          ).toString()) {
                                                                                        logFirebaseEvent('Button_update_app_state');
                                                                                        FFAppState().isCartShow = false;
                                                                                        FFAppState().cartTotalCount = QuickartGroup.addToCartCall.totalItems(
                                                                                          (_model.cartAdd?.jsonBody ?? ''),
                                                                                        )!;
                                                                                        FFAppState().cartSavingPrice = functions.stringToDouble(QuickartGroup.addToCartCall
                                                                                            .savingPrice(
                                                                                              (_model.cartAdd?.jsonBody ?? ''),
                                                                                            )!
                                                                                            .toString());
                                                                                        FFAppState().cartTotalPrice = functions.stringToDouble(QuickartGroup.addToCartCall
                                                                                            .totalPrice(
                                                                                              (_model.cartAdd?.jsonBody ?? ''),
                                                                                            )!
                                                                                            .toString());
                                                                                        FFAppState().refreshTrigger = true;
                                                                                        FFAppState().cartMessage = getJsonField(
                                                                                          (_model.cartAdd?.jsonBody ?? ''),
                                                                                          r'''$.data.small_order_message''',
                                                                                        ).toString();
                                                                                        safeSetState(() {});
                                                                                        logFirebaseEvent('Button_refresh_database_request');
                                                                                        safeSetState(() => _model.apiRequestCompleter2 = null);
                                                                                        await _model.waitForApiRequestCompleted2(maxWait: 5000);
                                                                                        logFirebaseEvent('Button_custom_action');
                                                                                        await actions.facebookEventClass(
                                                                                          getJsonField(
                                                                                            productModelItem,
                                                                                            r'''$.varient_id''',
                                                                                          ).toString(),
                                                                                          getJsonField(
                                                                                            productModelItem,
                                                                                            r'''$.product_name''',
                                                                                          ).toString(),
                                                                                          'product',
                                                                                          functions.stringToDouble(getJsonField(
                                                                                            productModelItem,
                                                                                            r'''$.price''',
                                                                                          ).toString()),
                                                                                          getJsonField(
                                                                                                productModelItem,
                                                                                                r'''$.cart_qty''',
                                                                                              ) +
                                                                                              1,
                                                                                          functions.stringToDouble(getJsonField(
                                                                                            productModelItem,
                                                                                            r'''$.mrp''',
                                                                                          ).toString()),
                                                                                          'add',
                                                                                          FFAppState().emptyJson,
                                                                                          'emptyjson',
                                                                                          ' ',
                                                                                          ' ',
                                                                                          ' ',
                                                                                          ' ',
                                                                                        );
                                                                                        logFirebaseEvent('Button_google_analytics_event');
                                                                                        logFirebaseEvent(
                                                                                          'Add To Cart',
                                                                                          parameters: {
                                                                                            'API Name': 'Add  To Cart',
                                                                                          },
                                                                                        );
                                                                                        logFirebaseEvent('Button_wait__delay');
                                                                                        await Future.delayed(
                                                                                          Duration(
                                                                                            milliseconds: 500,
                                                                                          ),
                                                                                        );
                                                                                      } else {
                                                                                        logFirebaseEvent('Button_show_snack_bar');
                                                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                                                          SnackBar(
                                                                                            content: Text(
                                                                                              getJsonField(
                                                                                                (_model.cartAdd?.jsonBody ?? ''),
                                                                                                r'''$.message''',
                                                                                              ).toString(),
                                                                                              style: GoogleFonts.montserrat(
                                                                                                color: FFAppConstants.indigoColor,
                                                                                                fontSize: 15.0,
                                                                                              ),
                                                                                              textAlign: TextAlign.start,
                                                                                            ),
                                                                                            duration: Duration(milliseconds: 1200),
                                                                                            backgroundColor: FFAppConstants.primaryPurpleE4D8F5,
                                                                                          ),
                                                                                        );
                                                                                      }
                                                                                    } else {
                                                                                      logFirebaseEvent('Button_show_snack_bar');
                                                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                                                        SnackBar(
                                                                                          content: Text(
                                                                                            getJsonField(
                                                                                              (_model.cartAdd?.jsonBody ?? ''),
                                                                                              r'''$.message''',
                                                                                            ).toString(),
                                                                                            style: GoogleFonts.montserrat(
                                                                                              color: FFAppConstants.indigoColor,
                                                                                              fontSize: 15.0,
                                                                                            ),
                                                                                            textAlign: TextAlign.start,
                                                                                          ),
                                                                                          duration: Duration(milliseconds: 1200),
                                                                                          backgroundColor: FFAppConstants.primaryPurpleE4D8F5,
                                                                                        ),
                                                                                      );
                                                                                    }
                                                                                  } else {
                                                                                    logFirebaseEvent('Button_show_snack_bar');
                                                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                                                      SnackBar(
                                                                                        content: Text(
                                                                                          FFAppConstants.internetString,
                                                                                          style: GoogleFonts.montserrat(
                                                                                            color: FFAppConstants.indigoColor,
                                                                                            fontWeight: FontWeight.w500,
                                                                                            fontSize: 15.0,
                                                                                          ),
                                                                                          textAlign: TextAlign.start,
                                                                                        ),
                                                                                        duration: Duration(milliseconds: 1500),
                                                                                        backgroundColor: FFAppConstants.primaryPurpleE4D8F5,
                                                                                      ),
                                                                                    );
                                                                                  }
                                                                                }

                                                                                safeSetState(() {});
                                                                              },
                                                                              text: 'ADD',
                                                                              options: FFButtonOptions(
                                                                                width: double.infinity,
                                                                                height: double.infinity,
                                                                                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                color: FFAppConstants.calculatorColor,
                                                                                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.montserrat(
                                                                                        fontWeight: FontWeight.w600,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      color: FFAppConstants.whiteColor,
                                                                                      fontSize: 12.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                elevation: 0.0,
                                                                                borderSide: BorderSide(
                                                                                  color: Colors.transparent,
                                                                                  width: 0.0,
                                                                                ),
                                                                                borderRadius: BorderRadius.circular(8.0),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  } else {
                                                                    return Visibility(
                                                                      visible: functions
                                                                              .checkVariantsWithStock(getJsonField(
                                                                            productModelItem,
                                                                            r'''$.varients''',
                                                                          )) ==
                                                                          true,
                                                                      child:
                                                                          Align(
                                                                        alignment: AlignmentDirectional(
                                                                            1.0,
                                                                            1.0),
                                                                        child:
                                                                            Container(
                                                                          width:
                                                                              90.0,
                                                                          height:
                                                                              30.0,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            borderRadius:
                                                                                BorderRadius.only(
                                                                              topLeft: Radius.circular(5.0),
                                                                              topRight: Radius.circular(5.0),
                                                                              bottomLeft: Radius.circular(5.0),
                                                                              bottomRight: Radius.circular(5.0),
                                                                            ),
                                                                            border:
                                                                                Border.all(
                                                                              color: FFAppConstants.calculatorColor,
                                                                              width: 0.0,
                                                                            ),
                                                                          ),
                                                                          child:
                                                                              Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            children: [
                                                                              Align(
                                                                                alignment: AlignmentDirectional(0.0, 0.0),
                                                                                child: FFButtonWidget(
                                                                                  onPressed: () async {
                                                                                    logFirebaseEvent('FEATURED_CATEGORY_PAGE__BTN_ON_TAP');
                                                                                    if (functions.checkVariantFeatureCondition(productModelItem) == true) {
                                                                                      logFirebaseEvent('Button_bottom_sheet');
                                                                                      await showModalBottomSheet(
                                                                                        isScrollControlled: true,
                                                                                        backgroundColor: Colors.transparent,
                                                                                        useSafeArea: true,
                                                                                        context: context,
                                                                                        builder: (context) {
                                                                                          return GestureDetector(
                                                                                            onTap: () {
                                                                                              FocusScope.of(context).unfocus();
                                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                                            },
                                                                                            child: Padding(
                                                                                              padding: MediaQuery.viewInsetsOf(context),
                                                                                              child: VarientBotttomSheetWidget(
                                                                                                productModel: productModelItem,
                                                                                                cartType: 'daily',
                                                                                              ),
                                                                                            ),
                                                                                          );
                                                                                        },
                                                                                      ).then((value) => safeSetState(() {}));

                                                                                      logFirebaseEvent('Button_refresh_database_request');
                                                                                      safeSetState(() => _model.apiRequestCompleter1 = null);
                                                                                      await _model.waitForApiRequestCompleted1(maxWait: 5000);
                                                                                    } else {
                                                                                      logFirebaseEvent('Button_custom_action');
                                                                                      _model.internetCheck = await actions.checkInternetConnection();
                                                                                      if (_model.internetCheck == true) {
                                                                                        logFirebaseEvent('Button_haptic_feedback');
                                                                                        HapticFeedback.mediumImpact();
                                                                                        logFirebaseEvent('Button_backend_call');
                                                                                        _model.addtoCartAPI1 = await QuickartGroup.addToCartCall.call(
                                                                                          userid: FFAppState().userID,
                                                                                          storeid: getJsonField(
                                                                                            FFAppState().zoneInfo,
                                                                                            r'''$.store_id''',
                                                                                          ).toString(),
                                                                                          deviceid: FFAppState().deviceID,
                                                                                          qty: functions.addRemoveQTY(
                                                                                              getJsonField(
                                                                                                productModelItem,
                                                                                                r'''$.cart_qty''',
                                                                                              ),
                                                                                              'remove'),
                                                                                          varientid: getJsonField(
                                                                                            productModelItem,
                                                                                            r'''$.varient_id''',
                                                                                          ).toString(),
                                                                                          itemPrice: getJsonField(
                                                                                            productModelItem,
                                                                                            r'''$.price''',
                                                                                          ).toString(),
                                                                                          itemName: getJsonField(
                                                                                            productModelItem,
                                                                                            r'''$.product_name''',
                                                                                          ).toString(),
                                                                                          platform: isiOS ? 'ios' : 'android',
                                                                                          zoneID: getJsonField(
                                                                                            FFAppState().zoneInfo,
                                                                                            r'''$.zone_id''',
                                                                                          ).toString(),
                                                                                        );

                                                                                        if ((_model.addtoCartAPI1?.succeeded ?? true)) {
                                                                                          logFirebaseEvent('Button_refresh_database_request');
                                                                                          safeSetState(() => _model.apiRequestCompleter2 = null);
                                                                                          await _model.waitForApiRequestCompleted2(maxWait: 5000);
                                                                                          logFirebaseEvent('Button_update_app_state');
                                                                                          FFAppState().isCartShow = false;
                                                                                          FFAppState().cartTotalCount = QuickartGroup.addToCartCall.totalItems(
                                                                                            (_model.addtoCartAPI1?.jsonBody ?? ''),
                                                                                          )!;
                                                                                          FFAppState().cartSavingPrice = functions.stringToDouble(QuickartGroup.addToCartCall
                                                                                              .savingPrice(
                                                                                                (_model.addtoCartAPI1?.jsonBody ?? ''),
                                                                                              )!
                                                                                              .toString());
                                                                                          FFAppState().cartTotalPrice = functions.stringToDouble(QuickartGroup.addToCartCall
                                                                                              .totalPrice(
                                                                                                (_model.addtoCartAPI1?.jsonBody ?? ''),
                                                                                              )!
                                                                                              .toString());
                                                                                          FFAppState().refreshTrigger = true;
                                                                                          FFAppState().cartMessage = getJsonField(
                                                                                            (_model.addtoCartAPI1?.jsonBody ?? ''),
                                                                                            r'''$.data.small_order_message''',
                                                                                          ).toString();
                                                                                          FFAppState().update(() {});
                                                                                          logFirebaseEvent('Button_google_analytics_event');
                                                                                          logFirebaseEvent(
                                                                                            'Remove From Cart',
                                                                                            parameters: {
                                                                                              'API Name': 'Add  To Cart',
                                                                                            },
                                                                                          );
                                                                                          logFirebaseEvent('Button_custom_action');
                                                                                          await actions.facebookEventClass(
                                                                                            getJsonField(
                                                                                              productModelItem,
                                                                                              r'''$.varient_id''',
                                                                                            ).toString(),
                                                                                            getJsonField(
                                                                                              productModelItem,
                                                                                              r'''$.product_name''',
                                                                                            ).toString(),
                                                                                            'product',
                                                                                            functions.stringToDouble(getJsonField(
                                                                                              productModelItem,
                                                                                              r'''$.price''',
                                                                                            ).toString()),
                                                                                            getJsonField(
                                                                                                  productModelItem,
                                                                                                  r'''$.cart_qty''',
                                                                                                ) -
                                                                                                1,
                                                                                            functions.stringToDouble(getJsonField(
                                                                                              productModelItem,
                                                                                              r'''$.mrp''',
                                                                                            ).toString()),
                                                                                            'remove',
                                                                                            FFAppState().emptyJson,
                                                                                            'emptyjson',
                                                                                            ' ',
                                                                                            ' ',
                                                                                            ' ',
                                                                                            ' ',
                                                                                          );
                                                                                          logFirebaseEvent('Button_wait__delay');
                                                                                          await Future.delayed(
                                                                                            Duration(
                                                                                              milliseconds: 500,
                                                                                            ),
                                                                                          );
                                                                                        } else {
                                                                                          logFirebaseEvent('Button_show_snack_bar');
                                                                                          ScaffoldMessenger.of(context).showSnackBar(
                                                                                            SnackBar(
                                                                                              content: Text(
                                                                                                QuickartGroup.addToCartCall.message(
                                                                                                  (_model.addtoCartAPI1?.jsonBody ?? ''),
                                                                                                )!,
                                                                                                style: TextStyle(
                                                                                                  color: FFAppConstants.indigoColor,
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontSize: 12.0,
                                                                                                ),
                                                                                              ),
                                                                                              duration: Duration(milliseconds: 4000),
                                                                                              backgroundColor: FFAppConstants.primaryPurpleE4D8F5,
                                                                                            ),
                                                                                          );
                                                                                        }
                                                                                      } else {
                                                                                        logFirebaseEvent('Button_show_snack_bar');
                                                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                                                          SnackBar(
                                                                                            content: Text(
                                                                                              FFAppConstants.internetString,
                                                                                              style: TextStyle(
                                                                                                color: FFAppConstants.indigoColor,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontSize: 15.0,
                                                                                              ),
                                                                                            ),
                                                                                            duration: Duration(milliseconds: 1500),
                                                                                            backgroundColor: FFAppConstants.primaryPurpleE4D8F5,
                                                                                          ),
                                                                                        );
                                                                                      }
                                                                                    }

                                                                                    safeSetState(() {});
                                                                                  },
                                                                                  text: '-',
                                                                                  options: FFButtonOptions(
                                                                                    width: 30.0,
                                                                                    height: 30.0,
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                    iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                    color: FFAppConstants.calculatorColor,
                                                                                    textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.montserrat(
                                                                                            fontWeight: FontWeight.w500,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          color: FFAppConstants.whiteColor,
                                                                                          fontSize: 20.0,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w500,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                    elevation: 0.0,
                                                                                    borderRadius: BorderRadius.only(
                                                                                      topLeft: Radius.circular(5.0),
                                                                                      bottomLeft: Radius.circular(5.0),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: AlignmentDirectional(0.0, 0.0),
                                                                                child: Container(
                                                                                  width: 30.0,
                                                                                  height: 30.0,
                                                                                  decoration: BoxDecoration(
                                                                                    color: FFAppConstants.whiteColor,
                                                                                  ),
                                                                                  child: Align(
                                                                                    alignment: AlignmentDirectional(0.0, 0.0),
                                                                                    child: Text(
                                                                                      getJsonField(
                                                                                        productModelItem,
                                                                                        r'''$.cart_qty''',
                                                                                      ).toString(),
                                                                                      textAlign: TextAlign.center,
                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                            font: GoogleFonts.montserrat(
                                                                                              fontWeight: FontWeight.bold,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                            ),
                                                                                            color: FFAppConstants.blackColor0A0A0A,
                                                                                            fontSize: 12.0,
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FontWeight.bold,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Builder(
                                                                                builder: (context) => FFButtonWidget(
                                                                                  onPressed: () async {
                                                                                    logFirebaseEvent('FEATURED_CATEGORY_PAGE__BTN_ON_TAP');
                                                                                    if (functions.checkVariantFeatureCondition(productModelItem) == true) {
                                                                                      logFirebaseEvent('Button_bottom_sheet');
                                                                                      await showModalBottomSheet(
                                                                                        isScrollControlled: true,
                                                                                        backgroundColor: Colors.transparent,
                                                                                        useSafeArea: true,
                                                                                        context: context,
                                                                                        builder: (context) {
                                                                                          return GestureDetector(
                                                                                            onTap: () {
                                                                                              FocusScope.of(context).unfocus();
                                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                                            },
                                                                                            child: Padding(
                                                                                              padding: MediaQuery.viewInsetsOf(context),
                                                                                              child: VarientBotttomSheetWidget(
                                                                                                productModel: productModelItem,
                                                                                                cartType: 'daily',
                                                                                              ),
                                                                                            ),
                                                                                          );
                                                                                        },
                                                                                      ).then((value) => safeSetState(() {}));

                                                                                      logFirebaseEvent('Button_refresh_database_request');
                                                                                      safeSetState(() => _model.apiRequestCompleter1 = null);
                                                                                      await _model.waitForApiRequestCompleted1(maxWait: 5000);
                                                                                    } else {
                                                                                      logFirebaseEvent('Button_custom_action');
                                                                                      _model.connectivityResult123 = await actions.checkInternetConnection();
                                                                                      if (_model.connectivityResult123 == true) {
                                                                                        logFirebaseEvent('Button_haptic_feedback');
                                                                                        HapticFeedback.mediumImpact();
                                                                                        if (getJsonField(
                                                                                              productModelItem,
                                                                                              r'''$.cart_qty''',
                                                                                            ) ==
                                                                                            getJsonField(
                                                                                              productModelItem,
                                                                                              r'''$.stock''',
                                                                                            )) {
                                                                                          logFirebaseEvent('Button_alert_dialog');
                                                                                          await showDialog(
                                                                                            context: context,
                                                                                            builder: (dialogContext) {
                                                                                              return Dialog(
                                                                                                elevation: 0,
                                                                                                insetPadding: EdgeInsets.zero,
                                                                                                backgroundColor: Colors.transparent,
                                                                                                alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                                                child: GestureDetector(
                                                                                                  onTap: () {
                                                                                                    FocusScope.of(dialogContext).unfocus();
                                                                                                    FocusManager.instance.primaryFocus?.unfocus();
                                                                                                  },
                                                                                                  child: CustomAlertDailogWidget(
                                                                                                    des: FFAppConstants.noStock,
                                                                                                    height: 150.0,
                                                                                                    title: ' ',
                                                                                                  ),
                                                                                                ),
                                                                                              );
                                                                                            },
                                                                                          );
                                                                                        } else {
                                                                                          logFirebaseEvent('Button_backend_call');
                                                                                          _model.apiResultAddCartwish = await QuickartGroup.addToCartCall.call(
                                                                                            userid: FFAppState().userID,
                                                                                            qty: functions.addRemoveQTY(
                                                                                                getJsonField(
                                                                                                  productModelItem,
                                                                                                  r'''$.cart_qty''',
                                                                                                ),
                                                                                                'add'),
                                                                                            storeid: getJsonField(
                                                                                              FFAppState().zoneInfo,
                                                                                              r'''$.store_id''',
                                                                                            ).toString(),
                                                                                            varientid: getJsonField(
                                                                                              productModelItem,
                                                                                              r'''$.varient_id''',
                                                                                            ).toString(),
                                                                                            deviceid: FFAppState().deviceID,
                                                                                            itemPrice: getJsonField(
                                                                                              productModelItem,
                                                                                              r'''$.price''',
                                                                                            ).toString(),
                                                                                            itemName: getJsonField(
                                                                                              productModelItem,
                                                                                              r'''$.product_name''',
                                                                                            ).toString(),
                                                                                            platform: isiOS ? 'ios' : 'android',
                                                                                            zoneID: getJsonField(
                                                                                              FFAppState().zoneInfo,
                                                                                              r'''$.zone_id''',
                                                                                            ).toString(),
                                                                                          );

                                                                                          if ((_model.apiResultAddCartwish?.succeeded ?? true)) {
                                                                                            if (FFAppConstants.checkStatus ==
                                                                                                getJsonField(
                                                                                                  (_model.apiResultAddCartwish?.jsonBody ?? ''),
                                                                                                  r'''$.status''',
                                                                                                ).toString()) {
                                                                                              logFirebaseEvent('Button_refresh_database_request');
                                                                                              safeSetState(() => _model.apiRequestCompleter2 = null);
                                                                                              await _model.waitForApiRequestCompleted2(maxWait: 5000);
                                                                                              logFirebaseEvent('Button_custom_action');
                                                                                              await actions.facebookEventClass(
                                                                                                getJsonField(
                                                                                                  productModelItem,
                                                                                                  r'''$.varient_id''',
                                                                                                ).toString(),
                                                                                                getJsonField(
                                                                                                  productModelItem,
                                                                                                  r'''$.product_name''',
                                                                                                ).toString(),
                                                                                                'product',
                                                                                                functions.stringToDouble(getJsonField(
                                                                                                  productModelItem,
                                                                                                  r'''$.price''',
                                                                                                ).toString()),
                                                                                                getJsonField(
                                                                                                      productModelItem,
                                                                                                      r'''$.cart_qty''',
                                                                                                    ) +
                                                                                                    1,
                                                                                                functions.stringToDouble(getJsonField(
                                                                                                  productModelItem,
                                                                                                  r'''$.mrp''',
                                                                                                ).toString()),
                                                                                                'add',
                                                                                                FFAppState().emptyJson,
                                                                                                'emptyjson',
                                                                                                ' ',
                                                                                                ' ',
                                                                                                ' ',
                                                                                                ' ',
                                                                                              );
                                                                                              logFirebaseEvent('Button_update_app_state');
                                                                                              FFAppState().isCartShow = false;
                                                                                              FFAppState().cartTotalCount = QuickartGroup.addToCartCall.totalItems(
                                                                                                (_model.apiResultAddCartwish?.jsonBody ?? ''),
                                                                                              )!;
                                                                                              FFAppState().cartSavingPrice = functions.stringToDouble(QuickartGroup.addToCartCall
                                                                                                  .savingPrice(
                                                                                                    (_model.apiResultAddCartwish?.jsonBody ?? ''),
                                                                                                  )!
                                                                                                  .toString());
                                                                                              FFAppState().cartTotalPrice = functions.stringToDouble(QuickartGroup.addToCartCall
                                                                                                  .totalPrice(
                                                                                                    (_model.apiResultAddCartwish?.jsonBody ?? ''),
                                                                                                  )!
                                                                                                  .toString());
                                                                                              FFAppState().refreshTrigger = true;
                                                                                              FFAppState().cartMessage = getJsonField(
                                                                                                (_model.apiResultAddCartwish?.jsonBody ?? ''),
                                                                                                r'''$.data.small_order_message''',
                                                                                              ).toString();
                                                                                              FFAppState().update(() {});
                                                                                              logFirebaseEvent('Button_google_analytics_event');
                                                                                              logFirebaseEvent(
                                                                                                'Add To Cart',
                                                                                                parameters: {
                                                                                                  'API Name': 'Add  To Cart',
                                                                                                },
                                                                                              );
                                                                                              logFirebaseEvent('Button_wait__delay');
                                                                                              await Future.delayed(
                                                                                                Duration(
                                                                                                  milliseconds: 500,
                                                                                                ),
                                                                                              );
                                                                                            } else {
                                                                                              logFirebaseEvent('Button_show_snack_bar');
                                                                                              ScaffoldMessenger.of(context).showSnackBar(
                                                                                                SnackBar(
                                                                                                  content: Text(
                                                                                                    getJsonField(
                                                                                                      (_model.apiResultAddCartwish?.jsonBody ?? ''),
                                                                                                      r'''$.message''',
                                                                                                    ).toString(),
                                                                                                    style: TextStyle(
                                                                                                      color: FFAppConstants.indigoColor,
                                                                                                      fontWeight: FontWeight.w500,
                                                                                                      fontSize: 12.0,
                                                                                                    ),
                                                                                                  ),
                                                                                                  duration: Duration(milliseconds: 4000),
                                                                                                  backgroundColor: FFAppConstants.primaryPurpleE4D8F5,
                                                                                                ),
                                                                                              );
                                                                                            }
                                                                                          } else {
                                                                                            logFirebaseEvent('Button_show_snack_bar');
                                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                                              SnackBar(
                                                                                                content: Text(
                                                                                                  getJsonField(
                                                                                                    (_model.apiResultAddCartwish?.jsonBody ?? ''),
                                                                                                    r'''$.message''',
                                                                                                  ).toString(),
                                                                                                  style: TextStyle(
                                                                                                    color: FFAppConstants.indigoColor,
                                                                                                    fontWeight: FontWeight.w500,
                                                                                                    fontSize: 12.0,
                                                                                                  ),
                                                                                                ),
                                                                                                duration: Duration(milliseconds: 4000),
                                                                                                backgroundColor: FFAppConstants.primaryPurpleE4D8F5,
                                                                                              ),
                                                                                            );
                                                                                          }
                                                                                        }
                                                                                      } else {
                                                                                        logFirebaseEvent('Button_show_snack_bar');
                                                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                                                          SnackBar(
                                                                                            content: Text(
                                                                                              FFAppConstants.internetString,
                                                                                              style: TextStyle(
                                                                                                color: FFAppConstants.indigoColor,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontSize: 15.0,
                                                                                              ),
                                                                                            ),
                                                                                            duration: Duration(milliseconds: 2150),
                                                                                            backgroundColor: FFAppConstants.primaryPurpleE4D8F5,
                                                                                          ),
                                                                                        );
                                                                                      }
                                                                                    }

                                                                                    safeSetState(() {});
                                                                                  },
                                                                                  text: '+',
                                                                                  options: FFButtonOptions(
                                                                                    width: 30.0,
                                                                                    height: 30.0,
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                    iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                    color: FFAppConstants.calculatorColor,
                                                                                    textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.montserrat(
                                                                                            fontWeight: FontWeight.w500,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          color: FFAppConstants.whiteColor,
                                                                                          fontSize: 20.0,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w500,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                    elevation: 0.0,
                                                                                    borderSide: BorderSide(
                                                                                      color: Colors.transparent,
                                                                                      width: 0.0,
                                                                                    ),
                                                                                    borderRadius: BorderRadius.only(
                                                                                      topRight: Radius.circular(5.0),
                                                                                      bottomRight: Radius.circular(5.0),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  }
                                                                },
                                                              ),
                                                            ),
                                                          ),
                                                      ],
                                                    ),
                                                  ),
                                                  if (functions
                                                          .checkVariantsWithStock(
                                                              getJsonField(
                                                        productModelItem,
                                                        r'''$.varients''',
                                                      )) ==
                                                      true)
                                                    Container(
                                                      decoration:
                                                          BoxDecoration(),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    -1.0, 0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              height: 35.0,
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child: Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        -1.0,
                                                                        0.0),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          5.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    getJsonField(
                                                                      productModelItem,
                                                                      r'''$.product_name''',
                                                                    )
                                                                        .toString()
                                                                        .maybeHandleOverflow(
                                                                          maxChars:
                                                                              35,
                                                                          replacement:
                                                                              '…',
                                                                        ),
                                                                    maxLines: 2,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.montserrat(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FFAppConstants.blackColor0A0A0A,
                                                                          fontSize:
                                                                              13.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            5.0,
                                                                            0.0,
                                                                            5.0,
                                                                            0.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          2.0,
                                                                          3.0,
                                                                          0.0),
                                                                      child:
                                                                          Text(
                                                                        getJsonField(
                                                                          productModelItem,
                                                                          r'''$.quantity''',
                                                                        ).toString(),
                                                                        textAlign:
                                                                            TextAlign.start,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.montserrat(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FFAppConstants.lightBlack7a7a7a,
                                                                              fontSize: 10.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          2.0,
                                                                          0.0,
                                                                          0.0),
                                                                      child:
                                                                          Text(
                                                                        getJsonField(
                                                                          productModelItem,
                                                                          r'''$.unit''',
                                                                        ).toString(),
                                                                        textAlign:
                                                                            TextAlign.start,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.montserrat(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FFAppConstants.lightBlack7a7a7a,
                                                                              fontSize: 10.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              if ((getJsonField(
                                                                    productModelItem,
                                                                    r'''$.varients''',
                                                                  ).toList().map<ProductCountStruct?>(ProductCountStruct.maybeFromMap).toList()
                                                                          as Iterable<
                                                                              ProductCountStruct?>)
                                                                      .withoutNulls
                                                                      .length >=
                                                                  2)
                                                                InkWell(
                                                                  splashColor:
                                                                      Colors
                                                                          .transparent,
                                                                  focusColor: Colors
                                                                      .transparent,
                                                                  hoverColor: Colors
                                                                      .transparent,
                                                                  highlightColor:
                                                                      Colors
                                                                          .transparent,
                                                                  onTap:
                                                                      () async {
                                                                    logFirebaseEvent(
                                                                        'FEATURED_CATEGORY_Row_3szwirbo_ON_TAP');
                                                                    logFirebaseEvent(
                                                                        'Row_bottom_sheet');
                                                                    await showModalBottomSheet(
                                                                      isScrollControlled:
                                                                          true,
                                                                      backgroundColor:
                                                                          Colors
                                                                              .transparent,
                                                                      useSafeArea:
                                                                          true,
                                                                      context:
                                                                          context,
                                                                      builder:
                                                                          (context) {
                                                                        return GestureDetector(
                                                                          onTap:
                                                                              () {
                                                                            FocusScope.of(context).unfocus();
                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                          },
                                                                          child:
                                                                              Padding(
                                                                            padding:
                                                                                MediaQuery.viewInsetsOf(context),
                                                                            child:
                                                                                VarientBotttomSheetWidget(
                                                                              productModel: productModelItem,
                                                                              cartType: 'daily',
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    ).then((value) =>
                                                                        safeSetState(() =>
                                                                            _model.returnJson10 =
                                                                                value));

                                                                    logFirebaseEvent(
                                                                        'Row_refresh_database_request');
                                                                    safeSetState(() =>
                                                                        _model.apiRequestCompleter2 =
                                                                            null);
                                                                    await _model.waitForApiRequestCompleted2(
                                                                        maxWait:
                                                                            5000);

                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .end,
                                                                    children: [
                                                                      if ((getJsonField(
                                                                            productModelItem,
                                                                            r'''$.varients''',
                                                                          ).toList().map<ProductCountStruct?>(ProductCountStruct.maybeFromMap).toList() as Iterable<ProductCountStruct?>)
                                                                              .withoutNulls
                                                                              .length >=
                                                                          2)
                                                                        Align(
                                                                          alignment: AlignmentDirectional(
                                                                              -1.0,
                                                                              0.0),
                                                                          child:
                                                                              Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                1.0,
                                                                                0.0,
                                                                                0.0,
                                                                                0.0),
                                                                            child:
                                                                                Text(
                                                                              '${(getJsonField(
                                                                                productModelItem,
                                                                                r'''$.varients''',
                                                                              ).toList().map<ProductCountStruct?>(ProductCountStruct.maybeFromMap).toList() as Iterable<ProductCountStruct?>).withoutNulls?.length?.toString()} options',
                                                                              textAlign: TextAlign.start,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.montserrat(
                                                                                      fontWeight: FontWeight.bold,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    color: FFAppConstants.indigoColor,
                                                                                    fontSize: 10.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            1.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            Icon(
                                                                          Icons
                                                                              .keyboard_arrow_down,
                                                                          color:
                                                                              FFAppConstants.indigoColor,
                                                                          size:
                                                                              24.0,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                            ],
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        5.0,
                                                                        5.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Container(
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children: [
                                                                        Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: [
                                                                            Align(
                                                                              alignment: AlignmentDirectional(-0.79, -0.97),
                                                                              child: Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(0.0, 2.0, 0.0, 0.0),
                                                                                child: RichText(
                                                                                  textScaler: MediaQuery.of(context).textScaler,
                                                                                  text: TextSpan(
                                                                                    children: [
                                                                                      TextSpan(
                                                                                        text: 'AED ',
                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                              font: GoogleFonts.montserrat(
                                                                                                fontWeight: FontWeight.w600,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                              color: FFAppConstants.blackColor0A0A0A,
                                                                                              fontSize: MediaQuery.sizeOf(context).width < 375.0 ? 12.0 : 13.0,
                                                                                              letterSpacing: 0.0,
                                                                                              fontWeight: FontWeight.w600,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                            ),
                                                                                      ),
                                                                                      TextSpan(
                                                                                        text: functions.setDecimalValue(getJsonField(
                                                                                          productModelItem,
                                                                                          r'''$.price''',
                                                                                        ).toString())!,
                                                                                        style: GoogleFonts.montserrat(
                                                                                          color: FFAppConstants.blackColor0A0A0A,
                                                                                          fontWeight: FontWeight.w600,
                                                                                          fontSize: MediaQuery.sizeOf(context).width < 375.0 ? 12.0 : 13.0,
                                                                                        ),
                                                                                      )
                                                                                    ],
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.readexPro(
                                                                                            fontWeight: FontWeight.w600,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          color: Color(0xFF0A0A0A),
                                                                                          fontSize: 13.0,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w600,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        Padding(
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              0.0,
                                                                              0.0,
                                                                              5.0,
                                                                              0.0),
                                                                          child:
                                                                              Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            children: [
                                                                              Builder(
                                                                                builder: (context) {
                                                                                  if (getJsonField(
                                                                                        productModelItem,
                                                                                        r'''$.price''',
                                                                                      ) !=
                                                                                      getJsonField(
                                                                                        productModelItem,
                                                                                        r'''$.mrp''',
                                                                                      )) {
                                                                                    return Padding(
                                                                                      padding: EdgeInsetsDirectional.fromSTEB(2.0, 0.0, 0.0, 0.0),
                                                                                      child: Row(
                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                        children: [
                                                                                          Text(
                                                                                            'AED',
                                                                                            textAlign: TextAlign.start,
                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                  font: GoogleFonts.montserrat(
                                                                                                    fontWeight: FontWeight.w600,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                                  color: FFAppConstants.lightBlack7a7a7a,
                                                                                                  fontSize: 10.0,
                                                                                                  letterSpacing: 0.0,
                                                                                                  fontWeight: FontWeight.w600,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  decoration: TextDecoration.lineThrough,
                                                                                                ),
                                                                                          ),
                                                                                          Padding(
                                                                                            padding: EdgeInsetsDirectional.fromSTEB(3.0, 0.0, 0.0, 0.0),
                                                                                            child: Text(
                                                                                              valueOrDefault<String>(
                                                                                                functions.setDecimalValue(getJsonField(
                                                                                                  productModelItem,
                                                                                                  r'''$.mrp''',
                                                                                                ).toString()),
                                                                                                '0',
                                                                                              ),
                                                                                              textAlign: TextAlign.start,
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    font: GoogleFonts.montserrat(
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                                    color: FFAppConstants.lightBlack7a7a7a,
                                                                                                    fontSize: 10.0,
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FontWeight.w600,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    decoration: TextDecoration.lineThrough,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                        ],
                                                                                      ),
                                                                                    );
                                                                                  } else {
                                                                                    return Container(
                                                                                      width: 10.0,
                                                                                      height: 10.0,
                                                                                      decoration: BoxDecoration(
                                                                                        color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                      ),
                                                                                    );
                                                                                  }
                                                                                },
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  if (((getJsonField(
                                                            productModelItem,
                                                            r'''$.varients''',
                                                          )
                                                                      .toList()
                                                                      .map<ProductCountStruct?>(
                                                                          ProductCountStruct
                                                                              .maybeFromMap)
                                                                      .toList()
                                                                  as Iterable<
                                                                      ProductCountStruct?>)
                                                              .withoutNulls
                                                              ?.length ==
                                                          1) &&
                                                      (FFAppConstants
                                                              .stockNotify ==
                                                          getJsonField(
                                                            productModelItem,
                                                            r'''$.varients[0].stock''',
                                                          ).toString()))
                                                    Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      decoration: BoxDecoration(
                                                        color: FFAppConstants
                                                            .greyBgd6d2d3,
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  8.0),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  8.0),
                                                        ),
                                                      ),
                                                      child: Stack(
                                                        children: [
                                                          Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        -1.0,
                                                                        0.0),
                                                                child:
                                                                    Container(
                                                                  width: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width *
                                                                      0.3,
                                                                  height: 35.0,
                                                                  decoration:
                                                                      BoxDecoration(),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            5.0,
                                                                            0.0,
                                                                            5.0,
                                                                            0.0),
                                                                    child: Text(
                                                                      getJsonField(
                                                                        productModelItem,
                                                                        r'''$.product_name''',
                                                                      )
                                                                          .toString()
                                                                          .maybeHandleOverflow(
                                                                            maxChars:
                                                                                40,
                                                                            replacement:
                                                                                '…',
                                                                          ),
                                                                      maxLines:
                                                                          2,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.montserrat(
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FFAppConstants.blackColor0A0A0A,
                                                                            fontSize:
                                                                                13.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            5.0,
                                                                            2.0,
                                                                            5.0,
                                                                            0.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          3.0,
                                                                          0.0),
                                                                      child:
                                                                          Text(
                                                                        getJsonField(
                                                                          productModelItem,
                                                                          r'''$.quantity''',
                                                                        ).toString(),
                                                                        textAlign:
                                                                            TextAlign.start,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.montserrat(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: Color(0xFF7A7A7A),
                                                                              fontSize: 10.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      getJsonField(
                                                                        productModelItem,
                                                                        r'''$.unit''',
                                                                      ).toString(),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.montserrat(
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                Color(0xFF7A7A7A),
                                                                            fontSize:
                                                                                10.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        -1.0,
                                                                        0.0),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          5.0,
                                                                          5.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    FFAppConstants
                                                                        .unavailable,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.montserrat(
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FFAppConstants.blackColor0A0A0A,
                                                                          fontSize:
                                                                              10.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            5.0,
                                                                            2.0,
                                                                            0.0,
                                                                            3.0),
                                                                child: Text(
                                                                  FFAppConstants
                                                                              .notifyMe ==
                                                                          getJsonField(
                                                                            productModelItem,
                                                                            r'''$.notify_me''',
                                                                          )
                                                                              .toString()
                                                                      ? FFAppConstants
                                                                          .notified
                                                                      : 'You will be notified.',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .montserrat(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            8.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          if (FFAppConstants
                                                                  .stockNotify ==
                                                              getJsonField(
                                                                productModelItem,
                                                                r'''$.stock''',
                                                              ).toString())
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      1.0,
                                                                      -1.0),
                                                              child: Builder(
                                                                builder:
                                                                    (context) {
                                                                  if (FFAppConstants
                                                                          .notifyMe ==
                                                                      getJsonField(
                                                                        productModelItem,
                                                                        r'''$.notify_me''',
                                                                      ).toString()) {
                                                                    return FlutterFlowIconButton(
                                                                      borderColor:
                                                                          Colors
                                                                              .transparent,
                                                                      borderRadius:
                                                                          30.0,
                                                                      buttonSize:
                                                                          46.0,
                                                                      icon:
                                                                          Icon(
                                                                        Icons
                                                                            .notifications_none_sharp,
                                                                        color: FFAppConstants
                                                                            .blackColor0A0A0A,
                                                                        size:
                                                                            25.0,
                                                                      ),
                                                                      showLoadingIndicator:
                                                                          true,
                                                                      onPressed:
                                                                          () async {
                                                                        logFirebaseEvent(
                                                                            'FEATURED_CATEGORY_notifications_none_sha');
                                                                        logFirebaseEvent(
                                                                            'IconButton_custom_action');
                                                                        _model.connnectivtyfavourites =
                                                                            await actions.checkInternetConnection();
                                                                        if (_model.connnectivtyfavourites ==
                                                                            true) {
                                                                          logFirebaseEvent(
                                                                              'IconButton_haptic_feedback');
                                                                          HapticFeedback
                                                                              .mediumImpact();
                                                                          logFirebaseEvent(
                                                                              'IconButton_backend_call');
                                                                          _model.favourites = await QuickartGroup
                                                                              .addnotifymeCall
                                                                              .call(
                                                                            productID:
                                                                                getJsonField(
                                                                              productModelItem,
                                                                              r'''$.product_id''',
                                                                            ).toString(),
                                                                            varientID:
                                                                                getJsonField(
                                                                              productModelItem,
                                                                              r'''$.varient_id''',
                                                                            ).toString(),
                                                                            userID:
                                                                                FFAppState().userID,
                                                                            platform:
                                                                                FFAppState().platform,
                                                                            fcmToken:
                                                                                FFAppState().fcmToken,
                                                                          );

                                                                          if ((_model.favourites?.succeeded ??
                                                                              true)) {
                                                                            logFirebaseEvent('IconButton_refresh_database_request');
                                                                            safeSetState(() =>
                                                                                _model.apiRequestCompleter2 = null);
                                                                            await _model.waitForApiRequestCompleted2(maxWait: 2000);
                                                                          } else {
                                                                            logFirebaseEvent('IconButton_show_snack_bar');
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              SnackBar(
                                                                                content: Text(
                                                                                  getJsonField(
                                                                                    (_model.favourites?.jsonBody ?? ''),
                                                                                    r'''$.message''',
                                                                                  ).toString(),
                                                                                  style: GoogleFonts.montserrat(
                                                                                    color: FFAppConstants.indigoColor,
                                                                                    fontWeight: FontWeight.w500,
                                                                                    fontSize: 12.0,
                                                                                  ),
                                                                                ),
                                                                                duration: Duration(milliseconds: 1000),
                                                                                backgroundColor: FFAppConstants.primaryPurpleE4D8F5,
                                                                              ),
                                                                            );
                                                                          }
                                                                        } else {
                                                                          logFirebaseEvent(
                                                                              'IconButton_show_snack_bar');
                                                                          ScaffoldMessenger.of(context)
                                                                              .showSnackBar(
                                                                            SnackBar(
                                                                              content: Text(
                                                                                FFAppConstants.internetString,
                                                                                style: GoogleFonts.montserrat(
                                                                                  color: FlutterFlowTheme.of(context).primaryText,
                                                                                  fontWeight: FontWeight.w500,
                                                                                  fontSize: 12.0,
                                                                                ),
                                                                              ),
                                                                              duration: Duration(milliseconds: 1000),
                                                                              backgroundColor: FFAppConstants.blackColor666666,
                                                                            ),
                                                                          );
                                                                        }

                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                    );
                                                                  } else {
                                                                    return Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          2.0,
                                                                          2.0,
                                                                          0.0),
                                                                      child:
                                                                          InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          logFirebaseEvent(
                                                                              'FEATURED_CATEGORY_CircleImage_95f9pthg_O');
                                                                          logFirebaseEvent(
                                                                              'CircleImage_navigate_to');

                                                                          context
                                                                              .pushNamed(NotifyProductsListScreenWidget.routeName);
                                                                        },
                                                                        child:
                                                                            Container(
                                                                          width:
                                                                              30.0,
                                                                          height:
                                                                              30.0,
                                                                          clipBehavior:
                                                                              Clip.antiAlias,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            shape:
                                                                                BoxShape.circle,
                                                                          ),
                                                                          child:
                                                                              Image.asset(
                                                                            'assets/images/notifyme.png',
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  }
                                                                },
                                                              ),
                                                            ),
                                                        ],
                                                      ),
                                                    ),
                                                ],
                                              ),
                                              Container(
                                                height: 20.0,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(8.0),
                                                    bottomRight:
                                                        Radius.circular(8.0),
                                                  ),
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Builder(
                                                      builder: (context) {
                                                        if (FFAppConstants
                                                                .percentageCheck <
                                                            getJsonField(
                                                              productModelItem,
                                                              r'''$.discountper''',
                                                            )) {
                                                          return Container(
                                                            height: 20.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FFAppConstants
                                                                  .green44AC20,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                topLeft: Radius
                                                                    .circular(
                                                                        8.0),
                                                              ),
                                                            ),
                                                            child: Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            3.0,
                                                                            0.0,
                                                                            2.0,
                                                                            0.0),
                                                                child: RichText(
                                                                  textScaler: MediaQuery.of(
                                                                          context)
                                                                      .textScaler,
                                                                  text:
                                                                      TextSpan(
                                                                    children: [
                                                                      TextSpan(
                                                                        text: FFAppConstants.discountperdouble >
                                                                                getJsonField(
                                                                                  productModelItem,
                                                                                  r'''$.discountper''',
                                                                                )
                                                                            ? functions.setDecimalValueWithCount(
                                                                                getJsonField(
                                                                                  productModelItem,
                                                                                  r'''$.discountper''',
                                                                                ).toString(),
                                                                                0,
                                                                                true)
                                                                            : functions.setDecimalValueWithCount(
                                                                                getJsonField(
                                                                                  productModelItem,
                                                                                  r'''$.discountper''',
                                                                                ).toString(),
                                                                                0,
                                                                                true),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.montserrat(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: Colors.white,
                                                                              fontSize: 10.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                      TextSpan(
                                                                        text:
                                                                            '% OFF',
                                                                        style: GoogleFonts
                                                                            .montserrat(
                                                                          color:
                                                                              Colors.white,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontSize:
                                                                              8.0,
                                                                        ),
                                                                      )
                                                                    ],
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.montserrat(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        } else {
                                                          return Container(
                                                            height: 10.0,
                                                            decoration:
                                                                BoxDecoration(),
                                                            child: Text(
                                                              '\n',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .readexPro(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    fontSize:
                                                                        15.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          );
                                                        }
                                                      },
                                                    ),
                                                    if (FFAppState()
                                                            .nullValue !=
                                                        getJsonField(
                                                          productModelItem,
                                                          r'''$.country_icon''',
                                                        ).toString())
                                                      Container(
                                                        width: 29.0,
                                                        height: 100.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFFF4F6F4),
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topLeft:
                                                                Radius.circular(
                                                                    valueOrDefault<
                                                                        double>(
                                                              FFAppConstants
                                                                          .percentageCheck <
                                                                      getJsonField(
                                                                        productModelItem,
                                                                        r'''$.discountper''',
                                                                      )
                                                                  ? 0.0
                                                                  : 8.0,
                                                              0.0,
                                                            )),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    8.0),
                                                          ),
                                                          border: Border.all(
                                                            color: Color(
                                                                0xFFDCE9D8),
                                                            width: 1.0,
                                                          ),
                                                        ),
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        0.0),
                                                            child:
                                                                CachedNetworkImage(
                                                              fadeInDuration:
                                                                  Duration(
                                                                      milliseconds:
                                                                          500),
                                                              fadeOutDuration:
                                                                  Duration(
                                                                      milliseconds:
                                                                          500),
                                                              imageUrl:
                                                                  getJsonField(
                                                                productModelItem,
                                                                r'''$.country_icon''',
                                                              ).toString(),
                                                              width: 20.0,
                                                              height: 20.0,
                                                              fit: BoxFit
                                                                  .contain,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    -1.0, -1.0),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          2.0, 25.0, 3.0, 0.0),
                                                  child: Builder(
                                                    builder: (context) {
                                                      if ((getJsonField(
                                                                productModelItem,
                                                                r'''$.feature_tags''',
                                                              ) !=
                                                              null) &&
                                                          ((getJsonField(
                                                                productModelItem,
                                                                r'''$.feature_tags''',
                                                              )
                                                                          .toList()
                                                                          .map<ProductCountStruct?>(ProductCountStruct
                                                                              .maybeFromMap)
                                                                          .toList()
                                                                      as Iterable<
                                                                          ProductCountStruct?>)
                                                                  .withoutNulls
                                                                  .length >
                                                              FFAppConstants
                                                                  .zeroValue)) {
                                                        return Container(
                                                          width: 30.0,
                                                          height: 100.0,
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Builder(
                                                            builder: (context) {
                                                              final featureTag =
                                                                  getJsonField(
                                                                productModelItem,
                                                                r'''$.feature_tags''',
                                                              ).toList();

                                                              return ListView
                                                                  .builder(
                                                                padding:
                                                                    EdgeInsets
                                                                        .zero,
                                                                reverse: true,
                                                                shrinkWrap:
                                                                    true,
                                                                scrollDirection:
                                                                    Axis.vertical,
                                                                itemCount:
                                                                    featureTag
                                                                        .length,
                                                                itemBuilder:
                                                                    (context,
                                                                        featureTagIndex) {
                                                                  final featureTagItem =
                                                                      featureTag[
                                                                          featureTagIndex];
                                                                  return Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          2.0),
                                                                      child:
                                                                          Container(
                                                                        width:
                                                                            28.0,
                                                                        height:
                                                                            28.0,
                                                                        clipBehavior:
                                                                            Clip.antiAlias,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          shape:
                                                                              BoxShape.circle,
                                                                        ),
                                                                        child: Image
                                                                            .network(
                                                                          getJsonField(
                                                                            featureTagItem,
                                                                            r'''$.image''',
                                                                          ).toString(),
                                                                          fit: BoxFit
                                                                              .cover,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              );
                                                            },
                                                          ),
                                                        );
                                                      } else {
                                                        return Text(
                                                          ' ',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .readexPro(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        );
                                                      }
                                                    },
                                                  ),
                                                ),
                                              ),
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    1.0, -1.0),
                                                child: Builder(
                                                  builder: (context) {
                                                    if (FFAppConstants
                                                            .isFavourite ==
                                                        getJsonField(
                                                          productModelItem,
                                                          r'''$.isFavourite''',
                                                        ).toString()) {
                                                      return Container(
                                                        width: 35.0,
                                                        height: 35.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFFF4F6F4),
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight:
                                                                Radius.circular(
                                                                    8.0),
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    8.0),
                                                          ),
                                                          border: Border.all(
                                                            color: Color(
                                                                0xFFDCE9D8),
                                                            width: 1.0,
                                                          ),
                                                        ),
                                                        child: InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            logFirebaseEvent(
                                                                'FEATURED_CATEGORY_PAGE_Icon1_ON_TAP');
                                                            logFirebaseEvent(
                                                                'Icon1_custom_action');
                                                            _model.connectivityResult =
                                                                await actions
                                                                    .checkInternetConnection();
                                                            if (_model
                                                                    .connectivityResult ==
                                                                true) {
                                                              logFirebaseEvent(
                                                                  'Icon1_haptic_feedback');
                                                              HapticFeedback
                                                                  .mediumImpact();
                                                              logFirebaseEvent(
                                                                  'Icon1_backend_call');
                                                              _model.addRemoveAPIResponse =
                                                                  await QuickartGroup
                                                                      .addremwishlistCall
                                                                      .call(
                                                                userid:
                                                                    FFAppState()
                                                                        .userID,
                                                                storeID:
                                                                    getJsonField(
                                                                  FFAppState()
                                                                      .zoneInfo,
                                                                  r'''$.store_id''',
                                                                ).toString(),
                                                                varientID:
                                                                    getJsonField(
                                                                  productModelItem,
                                                                  r'''$.varient_id''',
                                                                ).toString(),
                                                                deviceid:
                                                                    FFAppState()
                                                                        .deviceID,
                                                                platform: isiOS
                                                                    ? 'ios'
                                                                    : 'android',
                                                              );

                                                              if ((_model
                                                                      .addRemoveAPIResponse
                                                                      ?.succeeded ??
                                                                  true)) {
                                                                logFirebaseEvent(
                                                                    'Icon1_refresh_database_request');
                                                                safeSetState(() =>
                                                                    _model.apiRequestCompleter2 =
                                                                        null);
                                                                await _model
                                                                    .waitForApiRequestCompleted2(
                                                                        maxWait:
                                                                            5000);
                                                                logFirebaseEvent(
                                                                    'Icon1_update_app_state');

                                                                FFAppState()
                                                                    .update(
                                                                        () {});
                                                                logFirebaseEvent(
                                                                    'Icon1_custom_action');
                                                                await actions
                                                                    .facebookEventClass(
                                                                  getJsonField(
                                                                    productModelItem,
                                                                    r'''$.varient_id''',
                                                                  ).toString(),
                                                                  getJsonField(
                                                                    productModelItem,
                                                                    r'''$.product_name''',
                                                                  ).toString(),
                                                                  'remove',
                                                                  getJsonField(
                                                                    productModelItem,
                                                                    r'''$.price''',
                                                                  ),
                                                                  0,
                                                                  0.0,
                                                                  'wishList',
                                                                  FFAppState()
                                                                      .emptyJson,
                                                                  'c',
                                                                  ' ',
                                                                  ' ',
                                                                  ' ',
                                                                  ' ',
                                                                );
                                                                logFirebaseEvent(
                                                                    'Icon1_google_analytics_event');
                                                                logFirebaseEvent(
                                                                  'Remove From Wishlist',
                                                                  parameters: {
                                                                    'API Name':
                                                                        'Add Remove Wishlist',
                                                                  },
                                                                );
                                                              } else {
                                                                logFirebaseEvent(
                                                                    'Icon1_show_snack_bar');
                                                                ScaffoldMessenger.of(
                                                                        context)
                                                                    .showSnackBar(
                                                                  SnackBar(
                                                                    content:
                                                                        Text(
                                                                      getJsonField(
                                                                        (_model.addRemoveAPIResponse?.jsonBody ??
                                                                            ''),
                                                                        r'''$.message''',
                                                                      ).toString(),
                                                                      style: GoogleFonts
                                                                          .montserrat(
                                                                        color: FFAppConstants
                                                                            .indigoColor,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontSize:
                                                                            12.0,
                                                                      ),
                                                                    ),
                                                                    duration: Duration(
                                                                        milliseconds:
                                                                            4000),
                                                                    backgroundColor:
                                                                        FFAppConstants
                                                                            .primaryPurpleE4D8F5,
                                                                  ),
                                                                );
                                                              }
                                                            } else {
                                                              logFirebaseEvent(
                                                                  'Icon1_show_snack_bar');
                                                              ScaffoldMessenger
                                                                      .of(context)
                                                                  .showSnackBar(
                                                                SnackBar(
                                                                  content: Text(
                                                                    FFAppConstants
                                                                        .internetString,
                                                                    style: GoogleFonts
                                                                        .montserrat(
                                                                      color: FFAppConstants
                                                                          .blackColor0A0A0A,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontSize:
                                                                          12.0,
                                                                    ),
                                                                  ),
                                                                  duration: Duration(
                                                                      milliseconds:
                                                                          4000),
                                                                  backgroundColor:
                                                                      FFAppConstants
                                                                          .NeutralBlack50Color,
                                                                ),
                                                              );
                                                            }

                                                            safeSetState(() {});
                                                          },
                                                          child: Icon(
                                                            Icons
                                                                .favorite_sharp,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            size: 35.0,
                                                          ),
                                                        ),
                                                      );
                                                    } else {
                                                      return Container(
                                                        width: 35.0,
                                                        height: 35.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFFF4F6F4),
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight:
                                                                Radius.circular(
                                                                    8.0),
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    8.0),
                                                          ),
                                                          border: Border.all(
                                                            color: Color(
                                                                0xFFDCE9D8),
                                                            width: 1.0,
                                                          ),
                                                        ),
                                                        child: InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            logFirebaseEvent(
                                                                'FEATURED_CATEGORY_PAGE_Icon2_ON_TAP');
                                                            logFirebaseEvent(
                                                                'Icon2_custom_action');
                                                            _model.connectivityResult1 =
                                                                await actions
                                                                    .checkInternetConnection();
                                                            if (_model
                                                                    .connectivityResult1 ==
                                                                true) {
                                                              logFirebaseEvent(
                                                                  'Icon2_haptic_feedback');
                                                              HapticFeedback
                                                                  .mediumImpact();
                                                              logFirebaseEvent(
                                                                  'Icon2_backend_call');
                                                              _model.addRemoveAPIResult =
                                                                  await QuickartGroup
                                                                      .addremwishlistCall
                                                                      .call(
                                                                userid:
                                                                    FFAppState()
                                                                        .userID,
                                                                storeID:
                                                                    getJsonField(
                                                                  FFAppState()
                                                                      .zoneInfo,
                                                                  r'''$.store_id''',
                                                                ).toString(),
                                                                varientID:
                                                                    getJsonField(
                                                                  productModelItem,
                                                                  r'''$.varient_id''',
                                                                ).toString(),
                                                                deviceid:
                                                                    FFAppState()
                                                                        .deviceID,
                                                                platform: isiOS
                                                                    ? 'ios'
                                                                    : 'android',
                                                              );

                                                              if ((_model
                                                                      .addRemoveAPIResult
                                                                      ?.succeeded ??
                                                                  true)) {
                                                                logFirebaseEvent(
                                                                    'Icon2_refresh_database_request');
                                                                safeSetState(() =>
                                                                    _model.apiRequestCompleter2 =
                                                                        null);
                                                                await _model
                                                                    .waitForApiRequestCompleted2(
                                                                        maxWait:
                                                                            5000);
                                                                logFirebaseEvent(
                                                                    'Icon2_update_app_state');

                                                                FFAppState()
                                                                    .update(
                                                                        () {});
                                                                logFirebaseEvent(
                                                                    'Icon2_custom_action');
                                                                await actions
                                                                    .facebookEventClass(
                                                                  getJsonField(
                                                                    productModelItem,
                                                                    r'''$.varient_id''',
                                                                  ).toString(),
                                                                  getJsonField(
                                                                    productModelItem,
                                                                    r'''$.product_name''',
                                                                  ).toString(),
                                                                  'add',
                                                                  getJsonField(
                                                                    productModelItem,
                                                                    r'''$.price''',
                                                                  ),
                                                                  0,
                                                                  0.0,
                                                                  'wishList',
                                                                  FFAppState()
                                                                      .emptyJson,
                                                                  'c',
                                                                  ' ',
                                                                  ' ',
                                                                  ' ',
                                                                  ' ',
                                                                );
                                                                logFirebaseEvent(
                                                                    'Icon2_google_analytics_event');
                                                                logFirebaseEvent(
                                                                  'Add To Wishlist',
                                                                  parameters: {
                                                                    'API Name':
                                                                        'Add Remove Wishlist',
                                                                  },
                                                                );
                                                              } else {
                                                                logFirebaseEvent(
                                                                    'Icon2_show_snack_bar');
                                                                ScaffoldMessenger.of(
                                                                        context)
                                                                    .showSnackBar(
                                                                  SnackBar(
                                                                    content:
                                                                        Text(
                                                                      getJsonField(
                                                                        (_model.addRemoveAPIResult?.jsonBody ??
                                                                            ''),
                                                                        r'''$.message''',
                                                                      ).toString(),
                                                                      style: GoogleFonts
                                                                          .montserrat(
                                                                        color: FFAppConstants
                                                                            .blackColor0A0A0A,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontSize:
                                                                            12.0,
                                                                      ),
                                                                    ),
                                                                    duration: Duration(
                                                                        milliseconds:
                                                                            4000),
                                                                    backgroundColor:
                                                                        FFAppConstants
                                                                            .NeutralBlack50Color,
                                                                  ),
                                                                );
                                                              }
                                                            } else {
                                                              logFirebaseEvent(
                                                                  'Icon2_show_snack_bar');
                                                              ScaffoldMessenger
                                                                      .of(context)
                                                                  .showSnackBar(
                                                                SnackBar(
                                                                  content: Text(
                                                                    FFAppConstants
                                                                        .internetString,
                                                                    style: GoogleFonts
                                                                        .montserrat(
                                                                      color: FFAppConstants
                                                                          .blackColor0A0A0A,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontSize:
                                                                          12.0,
                                                                    ),
                                                                  ),
                                                                  duration: Duration(
                                                                      milliseconds:
                                                                          4000),
                                                                  backgroundColor:
                                                                      FFAppConstants
                                                                          .NeutralBlack50Color,
                                                                ),
                                                              );
                                                            }

                                                            safeSetState(() {});
                                                          },
                                                          child: Icon(
                                                            Icons
                                                                .favorite_border,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            size: 35.0,
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (FFAppState().isCartShow == true)
                      Align(
                        alignment: AlignmentDirectional(0.0, 1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              20.0, 0.0, 20.0, 20.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: FFAppConstants.indigoColor,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10.0),
                                topRight: Radius.circular(10.0),
                                bottomLeft: Radius.circular(10.0),
                                bottomRight: Radius.circular(10.0),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  10.0, 10.0, 10.0, 10.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  logFirebaseEvent(
                                      'FEATURED_CATEGORY_Row_izybqwbi_ON_TAP');
                                  if ((FFAppState().cartTotalCount < 1) &&
                                      (getJsonField(
                                            FFAppState().appInfo,
                                            r'''$.user_type''',
                                          ) ==
                                          null)) {
                                    logFirebaseEvent('Row_navigate_to');

                                    context.pushNamed(
                                        CartSubscriptionScreenWidget.routeName);

                                    logFirebaseEvent('Row_update_app_state');
                                    FFAppState().isCartShow = false;
                                    FFAppState().screenName =
                                        'subscriptionCart';
                                    safeSetState(() {});
                                    logFirebaseEvent('Row_custom_action');
                                    await actions.facebookEventClass(
                                      FFAppState().userID,
                                      ' ',
                                      ' ',
                                      FFAppState().cartTotalPrice,
                                      FFAppState().cartTotalCount,
                                      0.0,
                                      'cart',
                                      FFAppState().emptyJson,
                                      'subscription cart',
                                      ' ',
                                      ' ',
                                      ' ',
                                      ' ',
                                    );
                                    logFirebaseEvent(
                                        'Row_google_analytics_event');
                                    logFirebaseEvent(
                                      'Navigation',
                                      parameters: {
                                        'Navigate To':
                                            'Subscription Cart Screen',
                                        'Screen Name': 'Top Deal Screen',
                                      },
                                    );
                                  } else {
                                    logFirebaseEvent('Row_navigate_to');

                                    context.pushNamed(
                                        DailyCartScreenWidget.routeName);

                                    logFirebaseEvent('Row_update_app_state');
                                    FFAppState().isCartShow = false;
                                    FFAppState().screenName = 'dailyCart';
                                    safeSetState(() {});
                                    logFirebaseEvent('Row_custom_action');
                                    await actions.facebookEventClass(
                                      FFAppState().userID,
                                      ' ',
                                      ' ',
                                      FFAppState().cartTotalPrice,
                                      FFAppState().cartTotalCount,
                                      0.0,
                                      'cart',
                                      FFAppState().emptyJson,
                                      'daily cart',
                                      ' ',
                                      ' ',
                                      ' ',
                                      ' ',
                                    );
                                    logFirebaseEvent(
                                        'Row_google_analytics_event');
                                    logFirebaseEvent(
                                      'Navigation',
                                      parameters: {
                                        'Navigate To': 'Daily Cart Screen',
                                        'Screen Name': 'Top Deal Screen',
                                      },
                                    );
                                  }
                                },
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width -
                                                  60,
                                          decoration: BoxDecoration(),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Text(
                                            () {
                                              if (FFAppState().nullValue ==
                                                  FFAppState().cartMessage) {
                                                return '';
                                              } else if (FFAppState()
                                                          .cartMessage !=
                                                      null &&
                                                  FFAppState().cartMessage !=
                                                      '') {
                                                return FFAppState().cartMessage;
                                              } else {
                                                return '';
                                              }
                                            }(),
                                            textAlign: TextAlign.center,
                                            maxLines: 2,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.montserrat(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color:
                                                      FFAppConstants.whiteColor,
                                                  fontSize: 12.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 5.0, 0.0, 3.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              RichText(
                                                textScaler:
                                                    MediaQuery.of(context)
                                                        .textScaler,
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: functions
                                                          .additionFunctionInt(
                                                              FFAppState()
                                                                  .cartTotalCount,
                                                              FFAppState()
                                                                  .subCartTotalItem)
                                                          .toString(),
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .montserrat(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            color: FFAppConstants
                                                                .yellowColor,
                                                            fontSize: 16.0,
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
                                                    TextSpan(
                                                      text: ' item',
                                                      style: GoogleFonts
                                                          .montserrat(
                                                        color: FFAppConstants
                                                            .yellowColor,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 16.0,
                                                      ),
                                                    )
                                                  ],
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts
                                                            .montserrat(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 25.0,
                                                child: VerticalDivider(
                                                  thickness: 1.0,
                                                  color: FFAppConstants
                                                      .yellowColor,
                                                ),
                                              ),
                                              RichText(
                                                textScaler:
                                                    MediaQuery.of(context)
                                                        .textScaler,
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: 'AED ',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .montserrat(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            color: FFAppConstants
                                                                .yellowColor,
                                                            fontSize: 16.0,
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
                                                    TextSpan(
                                                      text: functions
                                                          .setDecimalValue(functions
                                                              .additionFunction(
                                                                  FFAppState()
                                                                      .cartTotalPrice,
                                                                  FFAppState()
                                                                      .subCartTotalPrice)
                                                              .toString())!,
                                                      style: GoogleFonts
                                                          .montserrat(
                                                        color: FFAppConstants
                                                            .yellowColor,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 16.0,
                                                      ),
                                                    )
                                                  ],
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts
                                                            .readexPro(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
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
                                        Builder(
                                          builder: (context) {
                                            if ((FFAppState().cartSavingPrice >
                                                    0.00) ||
                                                (FFAppState()
                                                        .subCartSavingAmount >
                                                    0.00)) {
                                              return RichText(
                                                textScaler:
                                                    MediaQuery.of(context)
                                                        .textScaler,
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: 'You have saved ',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .montserrat(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            color: FFAppConstants
                                                                .neutralWhiteF5F5F5,
                                                            fontSize: 10.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                    TextSpan(
                                                      text: 'AED ',
                                                      style: GoogleFonts
                                                          .montserrat(
                                                        color: FFAppConstants
                                                            .whiteColor,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 13.0,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: functions
                                                          .setDecimalValue(functions
                                                              .additionFunction(
                                                                  FFAppState()
                                                                      .cartSavingPrice,
                                                                  FFAppState()
                                                                      .subCartSavingAmount)
                                                              ?.toString())!,
                                                      style: GoogleFonts
                                                          .montserrat(
                                                        color: FFAppConstants
                                                            .whiteColor,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 13.0,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' on your order',
                                                      style: GoogleFonts
                                                          .montserrat(
                                                        color: FFAppConstants
                                                            .neutralWhiteF5F5F5,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 10.0,
                                                      ),
                                                    )
                                                  ],
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts
                                                            .readexPro(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              );
                                            } else {
                                              return Text(
                                                FFAppConstants.saveMsg,
                                                style:
                                                    FlutterFlowTheme.of(context)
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
                                                              .whiteColor,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                              );
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    if ((FFAppState().cartTotalCount > 0) ||
                        (FFAppState().subCartTotalItem > 0))
                      Align(
                        alignment: AlignmentDirectional(1.0, 1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 15.0, 130.0),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              logFirebaseEvent(
                                  'FEATURED_CATEGORY_cartbtnContainer_ON_TA');
                              logFirebaseEvent(
                                  'cartbtnContainer_update_app_state');
                              FFAppState().isCartShow =
                                  !(FFAppState().isCartShow ?? true);
                              safeSetState(() {});
                            },
                            child: Container(
                              width: 55.0,
                              height: 55.0,
                              decoration: BoxDecoration(
                                color: FFAppConstants.indigoColor,
                                shape: BoxShape.circle,
                              ),
                              child: Align(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Stack(
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 10.0, 0.0, 0.0),
                                      child: Icon(
                                        Icons.shopping_cart_sharp,
                                        color: Color(0xFFFEDF31),
                                        size: 24.0,
                                      ),
                                    ),
                                    if (functions
                                            .setIngeterValue(functions
                                                .additionFunctionInt(
                                                    FFAppState().cartTotalCount,
                                                    FFAppState()
                                                        .subCartTotalItem)
                                                .toString())
                                            .toString() !=
                                        '0')
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            8.0, 0.0, 0.0, 0.0),
                                        child: Container(
                                          width: 20.0,
                                          height: 20.0,
                                          decoration: BoxDecoration(
                                            color: FFAppConstants
                                                .NeutralBlack50Color,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Text(
                                              functions
                                                  .additionFunctionInt(
                                                      FFAppState()
                                                          .cartTotalCount,
                                                      FFAppState()
                                                          .subCartTotalItem)
                                                  .toString(),
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    font:
                                                        GoogleFonts.montserrat(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FFAppConstants
                                                        .blackColor0A0A0A,
                                                    fontSize: 10.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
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
                        ),
                      ),
                    if (FFAppState().refreshTrigger == true)
                      Container(
                        width: 10.0,
                        height: 20.0,
                        decoration: BoxDecoration(),
                        child: FlutterFlowTimer(
                          initialTime: _model.timerInitialTimeMs,
                          getDisplayTime: (value) =>
                              StopWatchTimer.getDisplayTime(
                            value,
                            hours: false,
                            milliSecond: false,
                          ),
                          controller: _model.timerController,
                          updateStateInterval: Duration(milliseconds: 1000),
                          onChanged: (value, displayTime, shouldUpdate) {
                            _model.timerMilliseconds = value;
                            _model.timerValue = displayTime;
                            if (shouldUpdate) safeSetState(() {});
                          },
                          onEnded: () async {
                            logFirebaseEvent(
                                'FEATURED_CATEGORY_Timer_molb5ouc_ON_TIME');
                            logFirebaseEvent('Timer_refresh_database_request');
                            safeSetState(
                                () => _model.apiRequestCompleter1 = null);
                            await _model.waitForApiRequestCompleted1(
                                maxWait: 5000);
                          },
                          textAlign: TextAlign.start,
                          style: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .override(
                                font: GoogleFonts.outfit(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                                color: Color(0x0014181B),
                                fontSize: 1.0,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontStyle,
                              ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
