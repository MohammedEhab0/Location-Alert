import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeState {
  final double? destLat;
  final double? destLng;
  final bool monitoring;
  final double alertDistance;
  final double? distanceToDestination;
  final LatLng? currentLocation;
  final Set<Marker> markers;
  final Set<Polyline> polylines;
  final bool alertTriggered; // NEW: prevents repeated notifications

  const HomeState({
    this.destLat,
    this.destLng,
    this.monitoring = false,
    this.alertDistance = 100.0,
    this.distanceToDestination,
    this.currentLocation,
    this.markers = const {},
    this.polylines = const {},
    this.alertTriggered = false, // default false
  });

  HomeState copyWith({
    double? destLat,
    double? destLng,
    bool? monitoring,
    double? alertDistance,
    double? distanceToDestination,
    LatLng? currentLocation,
    Set<Marker>? markers,
    Set<Polyline>? polylines,
    bool? alertTriggered, // NEW
  }) {
    return HomeState(
      destLat: destLat ?? this.destLat,
      destLng: destLng ?? this.destLng,
      monitoring: monitoring ?? this.monitoring,
      alertDistance: alertDistance ?? this.alertDistance,
      distanceToDestination: distanceToDestination ?? this.distanceToDestination,
      currentLocation: currentLocation ?? this.currentLocation,
      markers: markers ?? this.markers,
      polylines: polylines ?? this.polylines,
      alertTriggered: alertTriggered ?? this.alertTriggered, // NEW
    );
  }
}
