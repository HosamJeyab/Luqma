import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:luqma/provider/location_provider.dart';
import 'package:provider/provider.dart';

class PickLocation extends StatelessWidget {
  const PickLocation({super.key});

  @override
  Widget build(BuildContext context) {
    final locationProvider = Provider.of<LocationProvider>(context);
    locationProvider.init();
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: locationProvider.mapController,
            options: MapOptions(
              initialCenter: locationProvider.currentLocation,
              initialZoom: 13.0,
              onTap: (tapPosition, latLng) async {
                locationProvider.selectedLocation = latLng;
                await locationProvider.getAddressFromLatLng(latLng);
                locationProvider.notifyListeners();
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.Luqma',
              ),
              if (locationProvider.selectedLocation != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: locationProvider.selectedLocation!,
                      width: 80,
                      height: 80,
                      child: Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 40,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed:
                  locationProvider.selectedLocation == null
                      ? null
                      : () {
                        locationProvider.saveLocation();
                        Navigator.pop(
                          context,
                          locationProvider.selectedLocation,
                        );
                      },
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  "checkout.Confirm_Location".tr(),
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
