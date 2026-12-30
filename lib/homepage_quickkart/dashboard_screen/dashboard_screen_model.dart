import '/backend/api_requests/api_calls.dart';
import '/components/bottomnav_bar/bottomnav_bar_widget.dart';
import '/components/brand_widget/brand_widget_widget.dart';
import '/components/custom_alert_signup_dailog/custom_alert_signup_dailog_widget.dart';
import '/components/order_again_list_view/order_again_list_view_widget.dart';
import '/components/products_list_view/products_list_view_widget.dart';
import '/components/top_category_widget/top_category_widget_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/backend/schema/structs/index.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'dashboard_screen_widget.dart' show DashboardScreenWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class DashboardScreenModel extends FlutterFlowModel<DashboardScreenWidget> {
  ///  Local state fields for this page.

  String? selectedPage = 'null';

  bool bannerLoad = true;

  String searchType = 'search';

  String dashboardType = 'dashboard';

  String trialType = 'trial';

  String offersType = 'offers';

  String bannerTypeRefer = 'refer';

  bool isIntoPageShow = false;

  String bannerTypeTrial = 'trial';

  int lastDashboardRefreshKey = 0;

  bool isDashboardRefreshing = false;
    String bannerTypeOffer = 'offer';


  ///  State fields for stateful widgets in this page.

  Completer<ApiCallResponse>? apiRequestCompleter;
  // Stores action output result for [Backend Call - API (updateproductdetails)] action in DashboardScreen widget.
  ApiCallResponse? apiResultCartCount;
  // Stores action output result for [Backend Call - API (seosource)] action in DashboardScreen widget.
  ApiCallResponse? apiResultSeoSouDashboard;
  // Stores action output result for [Backend Call - API (appinfo)] action in DashboardScreen widget.
  ApiCallResponse? apiResultso1IOS;
  // Stores action output result for [Backend Call - API (appinfo)] action in DashboardScreen widget.
  ApiCallResponse? apiResultso;
  // Stores action output result for [Custom Action - generateReferralLink] action in DashboardScreen widget.
  String? refCodew;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController1;
  int carouselCurrentIndex1 = 1;

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController2;
  int carouselCurrentIndex2 = 0;

  // Model for productsListView component.
  late ProductsListViewModel productsListViewModel2;
  // Model for orderAgainListView component.
  late OrderAgainListViewModel orderAgainListViewModel;
  // State field(s) for Carouselsecond widget.
  CarouselSliderController? carouselsecondController;
  int carouselsecondCurrentIndex = 1;

  // Model for productsListView component.
  late ProductsListViewModel productsListViewModel4;
  // Model for brandWidget component.
  late BrandWidgetModel brandWidgetModel;
  // State field(s) for Timer widget.
  final timerInitialTimeMs = 100;
  int timerMilliseconds = 100;
  String timerValue = StopWatchTimer.getDisplayTime(
    100,
    hours: false,
    milliSecond: false,
  );
  FlutterFlowTimerController timerController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  // Model for bottomnavBar component.
  late BottomnavBarModel bottomnavBarModel;

  @override
  void initState(BuildContext context) {
    productsListViewModel2 =
        createModel(context, () => ProductsListViewModel());
    orderAgainListViewModel =
        createModel(context, () => OrderAgainListViewModel());
    productsListViewModel4 =
        createModel(context, () => ProductsListViewModel());
    brandWidgetModel = createModel(context, () => BrandWidgetModel());
    bottomnavBarModel = createModel(context, () => BottomnavBarModel());
  }

  @override
  void dispose() {
    productsListViewModel2.dispose();
    orderAgainListViewModel.dispose();
    productsListViewModel4.dispose();
    brandWidgetModel.dispose();
    timerController.dispose();
    bottomnavBarModel.dispose();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
