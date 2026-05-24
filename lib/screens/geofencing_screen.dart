import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../services/firebase_service.dart';

class GeofenceZone {
  final String name;
  final double lat;
  final double lng;
  final double radius; // meters

  const GeofenceZone(this.name, this.lat, this.lng, this.radius);
}

class GeofencingScreen extends StatefulWidget {
  const GeofencingScreen({super.key});

  @override
  State<GeofencingScreen> createState() => _GeofencingScreenState();
}

class _GeofencingScreenState extends State<GeofencingScreen> {
  final Completer<GoogleMapController> _mapController = Completer();
  StreamSubscription<Position>? _positionStream;

  Position? _currentPosition;
  String _status = "Checking location...";

  static const LatLng _fallbackCenter = LatLng(28.6139, 77.2090);

  final List<GeofenceZone> safeZones = const [
    GeofenceZone("India Gate", 28.6129, 77.2295, 2000),
    GeofenceZone("Connaught Place", 28.6315, 77.2167, 1500),
    GeofenceZone("Lotus Temple", 28.5535, 77.2588, 2000),
  ];

  @override
  void initState() {
    super.initState();
    _checkPermissionsAndStart();
  }

  Future<void> _checkPermissionsAndStart() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _status = "Location services are disabled.";
      });
      return;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      setState(() {
        _status = "Location permission denied.";
      });
      return;
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      await _updatePosition(position, saveToFirebase: false);
    } catch (_) {
      if (mounted) {
        setState(() {
          _status = "Waiting for current location...";
        });
      }
    }

    _startTracking();
  }

  void _startTracking() {
    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );

    _positionStream =
        Geolocator.getPositionStream(locationSettings: locationSettings).listen(
      _updatePosition,
      onError: (_) {
        if (mounted) {
          setState(() {
            _status = "Unable to track location.";
          });
        }
      },
    );
  }

  Future<void> _updatePosition(
    Position position, {
    bool saveToFirebase = true,
  }) async {
    final nextStatus = _checkGeofences(position);

    if (mounted) {
      setState(() {
        _currentPosition = position;
        _status = nextStatus;
      });
    }

    if (_mapController.isCompleted) {
      final controller = await _mapController.future;
      await controller.animateCamera(
        CameraUpdate.newLatLng(
          LatLng(position.latitude, position.longitude),
        ),
      );
    }

    if (saveToFirebase) {
      FirebaseService.saveLocationData(position, nextStatus);
    }
  }

  double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadiusMeters = 6371000;
    final dLat = _deg2rad(lat2 - lat1);
    final dLon = _deg2rad(lon2 - lon1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_deg2rad(lat1)) *
            cos(_deg2rad(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadiusMeters * c;
  }

  double _deg2rad(double deg) => deg * pi / 180;

  String _checkGeofences(Position pos) {
    for (final zone in safeZones) {
      final distance = _calculateDistance(
        pos.latitude,
        pos.longitude,
        zone.lat,
        zone.lng,
      );
      if (distance <= zone.radius) {
        return "You are inside ${zone.name} Safe Zone.";
      }
    }
    return "Warning: You are outside all Safe Zones.";
  }

  LatLng get _mapCenter => _currentPosition == null
      ? _fallbackCenter
      : LatLng(_currentPosition!.latitude, _currentPosition!.longitude);

  Set<Marker> get _markers {
    final markers = <Marker>{
      for (final zone in safeZones)
        Marker(
          markerId: MarkerId(zone.name),
          position: LatLng(zone.lat, zone.lng),
          infoWindow: InfoWindow(
            title: zone.name,
            snippet: "Safe zone radius: ${zone.radius.round()}m",
          ),
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        ),
    };

    if (_currentPosition != null) {
      markers.add(
        Marker(
          markerId: const MarkerId("current-location"),
          position: _mapCenter,
          infoWindow: const InfoWindow(title: "Your current location"),
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        ),
      );
    }

    return markers;
  }

  Set<Circle> get _circles => {
        for (final zone in safeZones)
          Circle(
            circleId: CircleId(zone.name),
            center: LatLng(zone.lat, zone.lng),
            radius: zone.radius,
            fillColor: Colors.green.withOpacity(0.14),
            strokeColor: Colors.green,
            strokeWidth: 2,
          ),
      };

  Future<void> _recenterMap() async {
    if (!_mapController.isCompleted) return;

    final controller = await _mapController.future;
    await controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: _mapCenter,
          zoom: _currentPosition == null ? 11 : 15,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSafe = _status.contains("Safe Zone");

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Text(
                      "Location Tracking",
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Your current location and safety status",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                height: 320,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    children: [
                      GoogleMap(
                        initialCameraPosition: const CameraPosition(
                          target: _fallbackCenter,
                          zoom: 11,
                        ),
                        markers: _markers,
                        circles: _circles,
                        myLocationEnabled: _currentPosition != null,
                        myLocationButtonEnabled: false,
                        zoomControlsEnabled: false,
                        mapToolbarEnabled: false,
                        onMapCreated: (controller) {
                          if (!_mapController.isCompleted) {
                            _mapController.complete(controller);
                          }
                          if (_currentPosition != null) {
                            _recenterMap();
                          }
                        },
                      ),
                      Positioned(
                        top: 16,
                        right: 16,
                        child: Material(
                          color: Colors.white.withOpacity(0.92),
                          borderRadius: BorderRadius.circular(8),
                          child: IconButton(
                            tooltip: "Recenter map",
                            onPressed: _recenterMap,
                            icon: Icon(
                              Icons.my_location,
                              color: Colors.grey[700],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 16,
                        child: _LocationStatusPanel(
                          status: _status,
                          position: _currentPosition,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(child: _buildStatusCard(isSafe)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildTrackingCard()),
                ],
              ),
              const SizedBox(height: 24),
              _buildSafetyInfoCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusCard(bool isSafe) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration,
      child: Column(
        children: [
          Icon(
            isSafe ? Icons.shield : Icons.warning_amber_rounded,
            color: isSafe ? Colors.green : Colors.orange,
            size: 32,
          ),
          const SizedBox(height: 12),
          Text(
            "Status",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isSafe ? "Safe" : "Warning",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isSafe ? Colors.green : Colors.orange,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingCard() {
    final isTracking = _currentPosition != null;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration,
      child: Column(
        children: [
          const Icon(
            Icons.location_on,
            color: Colors.blue,
            size: 32,
          ),
          const SizedBox(height: 12),
          Text(
            "Tracking",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isTracking ? "Active" : "Pending",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isTracking ? Colors.blue : Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyInfoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.shield,
                color: Colors.green,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                "Safety Information",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSafetyInfoItem("Green circles show monitored safe zones."),
          _buildSafetyInfoItem("Blue marker shows your current location."),
          _buildSafetyInfoItem("Use recenter to return to your location.",
              isHighlighted: true),
        ],
      ),
    );
  }

  Widget _buildSafetyInfoItem(String text, {bool isHighlighted = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: isHighlighted ? Colors.blue : Colors.green,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration get _cardDecoration => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      );
}

class _LocationStatusPanel extends StatelessWidget {
  final String status;
  final Position? position;

  const _LocationStatusPanel({
    required this.status,
    required this.position,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.location_on,
            color: Colors.blue,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  status,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
                if (position != null)
                  Text(
                    "${position!.latitude.toStringAsFixed(6)}, ${position!.longitude.toStringAsFixed(6)}",
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
