import 'dart:async';
import 'dart:io';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:appsflyer_sdk/appsflyer_sdk.dart';
import 'package:flutter/foundation.dart';
import 'package:quic_kart/custom_code/actions/facebook_event_class.dart'
    as actions;
import 'package:quic_kart/flutter_flow/flutter_flow_util.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quic_kart/backend/api_requests/api_calls.dart';
import 'package:quic_kart/flutter_flow/custom_functions.dart' as functions;

class AppsflyerService {
  static final AppsflyerService _instance = AppsflyerService._internal();
  factory AppsflyerService() => _instance;
  AppsflyerService._internal();

  AppsflyerSdk? _sdk;

  bool _deepLinkHandled = false;
  bool _installDataReceived = false;
  Timer? _deferredFallbackTimer;
  bool _isFirstInstallSession = true;
  // Zone information
  bool _zoneInfoLoaded = false;
  Future<void>? _zoneFetchFuture;
  LatLng? currentUserLocationValue;
  // ================= INITIALIZE =================

  Future<void> initialize() async {
    if (_sdk != null) return;

    if (Platform.isIOS) {
      final status =
          await AppTrackingTransparency.requestTrackingAuthorization();
      debugPrint("📣 ATT Status → $status");
    }

    final options = AppsFlyerOptions(
      afDevKey: "UcP5dBePhwjBa7aXRTbLD8",
      appId: "1624846848",
      showDebug: false,
      timeToWaitForATTUserAuthorization: 15,
    );

    _sdk = AppsflyerSdk(options);

    // 🔵 MUST register callbacks BEFORE initSdk
    _sdk!.onInstallConversionData(_onInstallConversionData);
    _sdk!.onDeepLinking(_onDeepLinking);
    // ✅ ADD THIS HERE 👇
    _sdk!.onAppOpenAttribution((res) {
      debugPrint("🔁 App Open Attribution: $res");

      final deepLinkValue = res["deep_link_value"];
      if (deepLinkValue != null && !_deepLinkHandled) {
        _deepLinkHandled = true;
        _navigate(
          deepLinkValue,
          Map<String, dynamic>.from(res),
        );
      }
    });
    await _sdk!.initSdk(
      registerConversionDataCallback: true, // 🔥 REQUIRED
      registerOnDeepLinkingCallback: true,
      registerOnAppOpenAttributionCallback: true,
    );

    _sdk!.startSDK();

    final afId = await _sdk!.getAppsFlyerUID() ?? "";
    debugPrint("✅ AppsFlyer initialized → ID: $afId");

    await _setCustomerUserIdFromStorage();
  }

  // ================= CALLBACKS =================

  /// 🔵 Deferred Deep Link (FIRST INSTALL ONLY)
  void _onInstallConversionData(dynamic res) {
    debugPrint("🔵 Install Conversion Data: $res");

    _installDataReceived = true;
    _deferredFallbackTimer?.cancel();
    _isFirstInstallSession = false;
    final payload = res["payload"];
    if (payload == null) return;

    final bool isFirstLaunch = payload["is_first_launch"] == true;
    final String? deepLinkValue = payload["deep_link_value"];

    if (!isFirstLaunch || deepLinkValue == null) return;
    print("G1-----deferred DL------>$deepLinkValue");
    print("G1-----deferred payload------>$payload");

    _navigate(deepLinkValue, payload);
  }

  /// 🔗 Normal / Deferred Deep Link
  Future<void> _onDeepLinking(DeepLinkResult dp) async {
    if (dp.status != Status.FOUND) return;

    final linkData = dp.deepLink;
    if (linkData == null) return;

    final deepLinkValue = linkData.deepLinkValue;
    final params = linkData.clickEvent ?? {};

    if (deepLinkValue == null || deepLinkValue.isEmpty) return;

    if (linkData.isDeferred == true) {
      debugPrint("⏳ Deferred DL detected");

      // if (_installDataReceived) return;

      // Start fallback timer (only once)
      if (Platform.isIOS) {
        _deferredFallbackTimer ??= Timer(const Duration(seconds: 6), () {
          if (_deepLinkHandled) return;

          debugPrint("⚠️ Attribution timeout → fallback deep link");
          _deepLinkHandled = true;
          _navigate(deepLinkValue, params);
        });
      } else {
        if (_deepLinkHandled) return;

        debugPrint("⚠️ Attribution timeout → fallback deep link");
        _deepLinkHandled = true;
        _navigate(deepLinkValue, params);
      }
      return;
    }

    // ✅ Normal deep link
    if (_deepLinkHandled) return;
    _deepLinkHandled = true;
    if (dp.status == Status.FOUND) {
      // Fetch zone information before opening deep-linked screen
      await _ensureZoneInfo();
    }
    _navigate(deepLinkValue, params);
  }

  // ================= NAVIGATION =================
  String _safe(dynamic v) => v?.toString() ?? "";
  void _navigate(String deepLinkValue, Map<String, dynamic> params) {
    final context = appNavigatorKey.currentContext;

    int _navigationRetryCount = 0;

    if (context == null) {
      if (_navigationRetryCount > 5) return;
      _navigationRetryCount++;

      Future.delayed(const Duration(milliseconds: 400), () {
        _navigate(deepLinkValue, params);
      });
      return;
    }

    String targetRoute = "/";
    // String utm =
    //     "utmSource=${params['utmSource']}&utmCampaign=${params['utmCampaign']}&utmNetwork=${params['utmCampaign']}&utmMedium=${params['utmMedium']}&utmKeyword=${params['utmKeyword']}&utmPlacement=${params['utmPlacement']}";
    String utm = "utmSource=${_safe(params['utmSource'])}"
        "&utmCampaign=${_safe(params['utmCampaign'])}"
        "&utmNetwork=${_safe(params['utmNetwork'])}"
        "&utmMedium=${_safe(params['utmMedium'])}"
        "&utmKeyword=${_safe(params['utmKeyword'])}"
        "&utmPlacement=${_safe(params['utmPlacement'])}";
    print("🏷️ G1-----url-------->$deepLinkValue--------------$utm");
    //Convert link → FlutterFlow route names .. G1
    if (deepLinkValue == "additional-categories") {
      final String? productName = params["name"]?.toString();
      targetRoute = "/additional-categories?name=$productName&$utm";
    } else if (deepLinkValue == "all-categories") {
      targetRoute = "/all-categories?$utm";
    } else if (deepLinkValue == "SignUpScreen") {
      final String? refCode = params["deep_link_sub1"]?.toString();
      if (FFAppState().isUserLogin == true) {
        targetRoute = "/quickartsplashScreen";
      } else {
        targetRoute = "/SignUpScreen?refCode=$refCode";
      }
    } else if (deepLinkValue == "top-selling-product-list") {
      targetRoute = "/top-selling-product-list?$utm";
    } else if (deepLinkValue == "recent-selling-product-list") {
      targetRoute = "/recent-selling-product-list?$utm";
    } else if (deepLinkValue == "sneaky-product") {
      targetRoute = "/sneaky-product?$utm";
    } else if (deepLinkValue == "subcategories-product-list") {
      final String? category = params["category"]?.toString();
      final String? catid = params["catid"]?.toString();
      final String? productName = params["name"]?.toString();
      final String? subcatid = params["subcatid"]?.toString();
      targetRoute =
          "/subcategories-product-list?category=$category&catid=$catid&name=$productName&subcatid=$subcatid&$utm";
    } else if (deepLinkValue == "brand-product-list") {
      final String? productName = params["name"]?.toString();
      final String? productId = params["id"]?.toString();
      targetRoute = "/brand-product-list?id=$productId&name=$productName&$utm";
    } else if (deepLinkValue == "banner-product-list") {
      final String? productName = params["name"]?.toString();
      final String? banner = params["banner"]?.toString();
      final String? type = params["type"]?.toString();
      targetRoute =
          "/banner-product-list?name=$productName&banner=$banner&type=$type&$utm";
    } else if (deepLinkValue == "occasional-product-list") {
      final String? productName = params["name"]?.toString();
      targetRoute = "/occasional-product-list?name=$productName&$utm";
    } else if (deepLinkValue == "search") {
      final String? productName = params["keyword"]?.toString();
      targetRoute = "/search?keyword=$productName&$utm";
    } else if (deepLinkValue == "product-details") {
      final String? productName = params["name"]?.toString();
      final String? productId = params["id"]?.toString();

      targetRoute = "/product-details?id=$productId&name=$productName&$utm";
    } else if (deepLinkValue == "search-popup-banner") {
      final String? productName = params["title"]?.toString();
      final String? productId = params["id"]?.toString();

      targetRoute =
          "/search-popup-banner?id=$productId&title=$productName&$utm";
    } else if (deepLinkValue == "featured-categories-product-list") {
      final String? productName = params["title"]?.toString();
      final String? productId = params["id"]?.toString();

      targetRoute =
          "/featured-categories-product-list?id=$productId&title=$productName&$utm";
    } else if (deepLinkValue == "dashboardScreen") {
      targetRoute = "/TrialPackcategories?$utm";
    } else if (deepLinkValue == "TrialPackcategories") {
      targetRoute = "/TrialPackcategories?$utm";
    } else if (deepLinkValue == "trialProductListing") {
      final String? productId = params["id"]?.toString();
      targetRoute = "/trialProductListing?id=$productId&$utm";
    } else if (deepLinkValue == "subscriptionOfferScreen") {
      targetRoute = "/subscriptionOfferScreen?$utm";
    } else {
      // if (FFAppState().isUserLogin == true) {

      //   targetRoute =
      //       "/dashboardScreen?$utm";
      // } else {
      print("🏷️ G1---------");
      targetRoute = "/quickartsplashScreen";
      // }
    }

    debugPrint("📍 Navigating → $targetRoute");
    GoRouter.of(context).go(targetRoute);
  }

  // ================= CUID =================

  Future<void> setCustomerUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("customUserId", userId);

    _sdk?.setCustomerUserId(userId);
    debugPrint("🔐 CUID set: $userId");
  }

  Future<void> logEvent(String eventName, Map<String, dynamic> params) async {
    if (_sdk == null) await initialize();

    try {
      await _sdk!.logEvent(eventName, params);
      print("📊 Event Logged: $eventName → $params");
    } catch (e) {
      print("❌ Event Error: $e");
    }
  }

  Future<void> _setCustomerUserIdFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString("customUserId");

    if (userId != null && userId.isNotEmpty) {
      _sdk?.setCustomerUserId(userId);
      debugPrint("🔐 Stored CUID restored");
    }
  }

  // ================= UTIL =================

  void resetDeepLinkSession() {
    _deepLinkHandled = false;
    _installDataReceived = false;
    _deferredFallbackTimer?.cancel();
  }

  AppsflyerSdk? get sdk => _sdk;
  Future<void> navigateFromNotification(
    String deepLink,
    Map<String, dynamic> params,
  ) async {
    await _ensureZoneInfo();

    await actions.facebookEventClass(
      deepLink,
      params['user_id']?.toString() ?? '',
      '',
      0.0,
      0,
      0.0,
      'pushNotificationOpened',
      params,
      '',
      '',
      '',
      '',
      '',
    );
    _navigate(deepLink, params);
  }

  Future<void> _ensureZoneInfo() async {
    if (_zoneInfoLoaded) {
      debugPrint("📍 Zone information already loaded");
      return;
    }

    // Prevent multiple simultaneous zone API requests.

    if (_zoneFetchFuture != null) {
      await _zoneFetchFuture;
      return;
    }

    _zoneFetchFuture = _fetchZoneInfo();

    try {
      await _zoneFetchFuture;
    } catch (e) {
      debugPrint("❌ Zone fetch error: $e");
    } finally {
      _zoneFetchFuture = null;
    }
  }

  Future<void> _fetchZoneInfo() async {
    try {
      // Default Dubai location
      const String defaultLatitude = '25.2048';
      const String defaultLongitude = '55.2708';

      String latitude = defaultLatitude;
      String longitude = defaultLongitude;
      currentUserLocationValue =
          await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));
      // Get current user location
      final location = currentUserLocationValue;

      if (location != null) {
        try {
          final currentLatitude =
              functions.getCurrentLatitudeLogitude(location, 'lat');

          final currentLongitude =
              functions.getCurrentLatitudeLogitude(location, 'lng');

          if (currentLatitude != null &&
              currentLongitude != null &&
              currentLatitude.toString().isNotEmpty &&
              currentLongitude.toString().isNotEmpty) {
            latitude = currentLatitude.toString();
            longitude = currentLongitude.toString();

            debugPrint("📍 Using Current User Location");
          } else {
            debugPrint("⚠️ Invalid location. Using Dubai default.");
          }
        } catch (e) {
          debugPrint("⚠️ Location error: $e");
          debugPrint("📍 Using Dubai default location");
        }
      } else {
        debugPrint("⚠️ Current location unavailable");
        debugPrint("📍 Using Dubai default location");
      }

      debugPrint("📍 Fetching Zone Information");
      debugPrint("Latitude: $latitude");
      debugPrint("Longitude: $longitude");
      debugPrint("User ID: ${FFAppState().userID}");

      // Call Zone API
      final response = await QuickartZoneGroup.getZoneIDCall.call(
        lat: latitude,
        lng: longitude,
        userid: FFAppState().userID,
        addressID: '',
      );

      if (response.succeeded) {
        debugPrint("✅ Zone API Success");
        debugPrint("📍 Zone API Response: ${response.jsonBody}");

        final zoneData = getJsonField(
          response.jsonBody ?? '',
          r'''$.data''',
        );

        if (zoneData != null) {
          FFAppState().zoneInfo = zoneData;

          _zoneInfoLoaded = true;

          debugPrint(
            "✅ Zone Info Stored: ${FFAppState().zoneInfo}",
          );
        } else {
          debugPrint("⚠️ Zone API data is empty");
        }
      } else {
        debugPrint("❌ Zone API Failed");
        debugPrint("Response: ${response.jsonBody}");
      }
    } catch (e, stackTrace) {
      debugPrint("❌ Zone API Exception: $e");
      debugPrint("$stackTrace");
    }
  }
}
