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

bool isOfferUnlocked(
  double cartTotal,
  dynamic offerJson,
  double previousCartTotal,
  String isAddd,
) {
  // print("G1---isOfferUnlocked-->$cartTotal --&--  $previousCartTotal");
  if (offerJson == null || offerJson is! List) {
    // print("G1---isOfferUnlocked.   3-->false    $isAddd");
    return false;
  }

  for (final offer in offerJson) {
    final thresholdAmount = double.tryParse(
          offer["threshold_amount"]?.toString() ?? "0",
        ) ??
        0.0;

    if (previousCartTotal < thresholdAmount && cartTotal >= thresholdAmount) {
      // print("G1---isOfferUnlocked.   1-->true.  $isAddd");
      return true;
    }
  }
  // print("G1---isOfferUnlocked.   2-->false.   $isAddd");
  return false;
}
