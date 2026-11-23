// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!

import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'dart:async';

Future<bool> startAddressFetch() async {
  // Start fetching without waiting for the result.
  unawaited(_fetchAddressInBackground());

  // Return immediately so the UI flow can continue.
  return true;
}

Future<void> _fetchAddressInBackground() async {
  try {
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    final placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    if (placemarks.isEmpty) return;

    final place = placemarks.first;
    print("G1----placemarks--->${placemarks.first}");
    final parts = [
      place.street,
      place.subLocality,
      place.locality,
      place.administrativeArea,
      place.country,
    ].where((v) => v != null && v.trim().isNotEmpty);

    final address = parts.join(', ');
    print("G1----current--->$address");
    FFAppState().update(() {
      FFAppState().selectedAddress = address;
      FFAppState().gLatitude = position.latitude;
      FFAppState().gLongitude = position.longitude;
      FFAppState().selectedAddressNew = address;
    });

    print('Background address updated: $address');
  } catch (e) {
    print('Background address error: $e');
  }
}
