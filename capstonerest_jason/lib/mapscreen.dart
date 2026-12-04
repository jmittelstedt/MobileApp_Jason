import 'package:capstonerest_jason/appdrawer.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class CreateMapScreen extends StatefulWidget {
  final double lat;
  final double lng;

  const CreateMapScreen({super.key, required this.lat, required this.lng});

  @override
  State<CreateMapScreen> createState() => _CreateMapScreenState();
}

class _CreateMapScreenState extends State<CreateMapScreen> {
  final MapController _mapController = MapController();
  final List<LatLng> _pins = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar
      appBar: AppBar(
        title: const Text('Map'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      // Navigation Drawer
      drawer: const AppDrawer(),

      // OpenStreetMap
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: LatLng(widget.lat, widget.lng),
              initialZoom: 13.0,
              onTap: (tapPosition, point) {
                setState(() {
                  _pins.clear();
                  _pins.add(point);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Lat: ${point.latitude}, Lng: ${point.longitude}',
                    ),
                  ),
                );
              },
            ),

            children: [
              // OpenStreetMap Tile Layer
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.your_app_name',
              ),

              // Location Marker
              MarkerLayer(
                markers: [
                  Marker(
                    point: LatLng(widget.lat, widget.lng),
                    width: 40,
                    height: 40,
                    child: const Icon(
                      Icons.location_pin,
                      color: Colors.red,
                      size: 40,
                    ),
                  ),
                  ..._pins.map(
                    (point) => Marker(
                      point: point,
                      width: 40,
                      height: 40,
                      child: const Icon(
                        Icons.location_pin,
                        color: Colors.blue,
                        size: 40,
                      ),
                    ),
                  ),
                ],
              ),

              // OpenStreetMap Attribution
              RichAttributionWidget(
                attributions: [
                  TextSourceAttribution(
                    'OpenStreetMap contributors',
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
          // Instructions banner
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: IgnorePointer(
              child: Card(
                color: Colors.white.withOpacity(0.92),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Text(
                    'Tap the map to select a location, then press the back button.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'zoomIn',
            onPressed: () {
              final zoom = _mapController.camera.zoom;
              _mapController.move(_mapController.camera.center, zoom + 1);
            },
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'zoomOut',
            onPressed: () {
              final zoom = _mapController.camera.zoom;
              _mapController.move(_mapController.camera.center, zoom - 1);
            },
            child: const Icon(Icons.remove),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'backarrow',
            onPressed: () {
              //context.go('/events');

              var selectedLat = 33.9243; // Default latitude
              var selectedLng = -84.3785; // Default longitude
              if (_pins.isNotEmpty) {
                selectedLat = _pins.last.latitude;
                selectedLng = _pins.last.longitude;
              }

              final selectedLocation = {
                'lat': selectedLat, // must be a double
                'lng': selectedLng, // must be a double
              };

              // 2. Return to the previous page and send the map back
              context.pop(selectedLocation);
            },
            child: const Icon(Icons.arrow_back),
          ),
        ],
      ),
    );
  }
}
