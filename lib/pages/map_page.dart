import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../models/section.dart';

class MapPage extends StatefulWidget {
  final Section section;
  final SectionRoute? sectionRoute;

  const MapPage({
    super.key,
    required this.section,
    this.sectionRoute,
  });

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MapController _mapController = MapController();
  final Distance _distance = const Distance();

  LatLng? currentLocation;
  double currentBearing = 0;

  StreamSubscription<Position>? positionStream;

  List<LatLng> fullRoute = [];
  int nearestIndex = 0;

  // ---------------- INIT ----------------
  @override
  void initState() {
    super.initState();

    if (widget.sectionRoute != null) {
      fullRoute =
          widget.sectionRoute!.route.map((p) => LatLng(p.lat, p.lng)).toList();
    }

    _startLiveTracking();
  }

  @override
  void dispose() {
    positionStream?.cancel();
    super.dispose();
  }

  // ---------------- LIVE GPS ----------------
  Future<void> _startLiveTracking() async {
    if (!await Geolocator.isLocationServiceEnabled()) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) return;

    positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 5,
      ),
    ).listen((pos) {
      final LatLng newLoc = LatLng(pos.latitude, pos.longitude);

      setState(() {
        currentLocation = newLoc;
        currentBearing = pos.heading;
        _updateNearestIndex();
      });

      _mapController.move(newLoc, 18);
    });
  }

  // ---------------- NEAREST ROUTE POINT ----------------
  void _updateNearestIndex() {
    if (currentLocation == null || fullRoute.isEmpty) return;

    double minDist = double.infinity;

    for (int i = nearestIndex; i < fullRoute.length; i++) {
      final d = _distance.as(
        LengthUnit.Meter,
        currentLocation!,
        fullRoute[i],
      );

      if (d < minDist) {
        minDist = d;
        nearestIndex = i;
      }
    }
  }

  // ---------------- ROUTES ----------------
  List<LatLng> get greenRoute {
    if (fullRoute.isEmpty) return [];
    return fullRoute.sublist(nearestIndex);
  }

  List<LatLng> get blueRoute {
    if (currentLocation == null || greenRoute.isEmpty) return [];
    return [currentLocation!, greenRoute.first];
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    final LatLng destination = LatLng(widget.section.lat, widget.section.lng);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.section.name),
        backgroundColor: Colors.red,
      ),
      body: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: destination,
          initialZoom: 16,
          minZoom: 14,
          maxZoom: 22,
        ),
        children: [
          // ---------------- MAP ----------------
          TileLayer(
            urlTemplate: "https://{s}.google.com/vt/lyrs=s&x={x}&y={y}&z={z}",
            subdomains: const ['mt0', 'mt1', 'mt2', 'mt3'],
          ),

          // ---------------- BLUE ROUTE ----------------
          if (blueRoute.isNotEmpty)
            PolylineLayer(
              polylines: [
                Polyline(
                  points: blueRoute,
                  strokeWidth: 4,
                  color: Colors.blueAccent,
                ),
              ],
            ),

          // ---------------- GREEN ROUTE ----------------
          if (greenRoute.isNotEmpty)
            PolylineLayer(
              polylines: [
                Polyline(
                  points: greenRoute,
                  strokeWidth: 5,
                  color: Colors.greenAccent,
                ),
              ],
            ),

          // ---------------- DESTINATION MARKER + NAME ----------------
          MarkerLayer(
            markers: [
              Marker(
                point: destination,
                width: 120,
                height: 80,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: const [
                          BoxShadow(blurRadius: 4, color: Colors.black26),
                        ],
                      ),
                      child: Text(
                        widget.section.name,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.location_pin,
                      size: 45,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
            ],
          ),

          // ---------------- CURRENT LOCATION MARKER + NAME ----------------
          if (currentLocation != null)
            MarkerLayer(
              markers: [
                Marker(
                  point: currentLocation!,
                  width: 120,
                  height: 80,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                          boxShadow: const [
                            BoxShadow(blurRadius: 4, color: Colors.black26),
                          ],
                        ),
                        child: const Text(
                          "Current Location",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Transform.rotate(
                        angle: currentBearing * pi / 180,
                        child: const Icon(
                          Icons.navigation,
                          size: 40,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
