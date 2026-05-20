import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart' as geo;
import 'package:mechalink/Features/Controllers/location_controller.dart';

class Location1 extends StatefulWidget {
  const Location1({super.key});

  @override
  State<Location1> createState() => _Location1State();
}

class _Location1State extends State<Location1> {
  final LocationController controller = Get.find();

  GoogleMapController? mapController;

  final LatLng initialPosition = const LatLng(31.5204, 74.3587);

  LatLng? selectedLocation;

  final TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: initialPosition,
              zoom: 14,
            ),
            onMapCreated: (GoogleMapController controller) {
              mapController = controller;
            },
            markers: {
              if (selectedLocation != null)
                Marker(
                  markerId: const MarkerId("selected"),
                  position: selectedLocation!,
                ),
            },
          ),
          Positioned(
            top: 50,
            left: 15,
            right: 15,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                controller: textController,
                onChanged: controller.getSuggestions,
                decoration: const InputDecoration(
                  hintText: "Search Location",
                  border: InputBorder.none,
                  icon: Icon(Icons.search),
                ),
              ),
            ),
          ),
          Obx(() {
            if (controller.predictions.isEmpty) {
              return const SizedBox();
            }
            return Positioned(
              top: 110,
              left: 15,
              right: 15,
              child: Container(
                color: Colors.white,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: controller.predictions.length,
                  itemBuilder: (context, index) {
                    final item = controller.predictions[index];
                    return ListTile(
                      title: Text(item['description']),
                      onTap: () async {
                        final place = item['description'];
                        textController.text = place;
                        controller.predictions.clear();
                        List<geo.Location> locations =
                        await geo.locationFromAddress(place);
                        final loc = locations.first;
                        final newPosition = LatLng(
                          loc.latitude,
                          loc.longitude,
                        );
                        setState(() {
                          selectedLocation = newPosition;
                        });
                        mapController?.animateCamera(
                          CameraUpdate.newLatLngZoom(newPosition, 15),
                        );
                      },
                    );
                  },
                ),
              ),
            );
          }),
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.all(15),
              ),
              onPressed: () {
                if (selectedLocation == null) {
                  Get.snackbar("Error", "Please select location first");
                  return;
                }
                Get.back(result: {
                  "location": textController.text,
                  "lat": selectedLocation!.latitude,
                  "lng": selectedLocation!.longitude,
                });
              },
              child: const Text(
                "Confirm Location",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}