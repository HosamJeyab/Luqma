import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocationProvider extends ChangeNotifier {
  Position? currentPosition;
  LatLng currentLocation = LatLng(31.9454, 35.9284);
  LatLng? selectedLocation;
  final MapController mapController = MapController();
  String? address;

  init() {
    loadLocation();
  }

  Future<void> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    //check if gps is enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("GPS is not enabled");
    }

    //check if location permission is granted
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception("Location permission is denied");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permission is denied forever");
    }

    // get the location
    currentPosition = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    notifyListeners();
  }

  Future<void> loadCurrentLocation() async {
    try {
      await getCurrentLocation();
      if (currentPosition != null) {
        currentLocation = LatLng(
          currentPosition!.latitude,
          currentPosition!.longitude,
        );
        selectedLocation = currentLocation;

        await getAddressFromLatLng(selectedLocation!);

        mapController.move(currentLocation, 13.0);
      }
      notifyListeners();
    } catch (e) {
      print("Error loading location: $e");
    }
  }

  // get address from latlng
  Future<void> getAddressFromLatLng(LatLng latLng) async {
    final url = Uri.parse(
      "https://nominatim.openstreetmap.org/reverse"
      "?format=json"
      "&lat=${latLng.latitude}"
      "&lon=${latLng.longitude}",
    );

    final response = await http.get(url, headers: {"User-Agent": "Luqma-app"});

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final addr = data["address"];

      String street = addr["road"] ?? addr["suburb"] ?? "";
      String city = addr["city"] ?? addr["town"] ?? addr["village"] ?? "";

      address = street.isNotEmpty ? "$street, $city" : city;
      notifyListeners();
    }
  }

  //save location to storeg
  Future<void> saveLocation() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble("lat", selectedLocation!.latitude);
    await prefs.setDouble("lng", selectedLocation!.longitude);
    await prefs.setString("address", address!);
  }

  //load location from storeg
  Future<void> loadLocation() async {
    final prefs = await SharedPreferences.getInstance();
    final lat = prefs.getDouble("lat");
    final lng = prefs.getDouble("lng");
    final addr = prefs.getString("address");
    if (lat != null && lng != null && addr != null) {
      selectedLocation = LatLng(lat, lng);
      address = addr;
      notifyListeners();
    }
  }
}
