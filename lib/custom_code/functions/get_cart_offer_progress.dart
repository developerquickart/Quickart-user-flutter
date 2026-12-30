import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

double getCartOfferProgress(
  double cartTotal,
  dynamic offerJson,
  bool isLuckyDraw,
  double luckyThresholdAmount,
) {
  double maxValue = 0.0;
  if (isLuckyDraw == true) {
    maxValue = luckyThresholdAmount;
  } else {
    // print("G1----offerJson--->$offerJson");
    maxValue = offerJson is List && offerJson.isNotEmpty
        ? double.tryParse(
              offerJson.last["threshold_amount"]?.toString() ?? "0",
            ) ??
            0.0
        : 0.0;
  }
  // print("G1----0--->$cartTotal &&& $maxValue");

  if (maxValue <= 0 || cartTotal <= 0) {
    return 0.0;
  }

  final progress = (cartTotal / maxValue).clamp(0.0, 1.0);

  // print("G1----PROGRESS--->$progress");

  return progress;
}

