// lib/cubits/home/home_cubit.dart
import 'dart:async';
import 'dart:ui';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../services/location_service.dart';
import '../../services/notification_service.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final LocationService locationService;
  final NotificationService notificationService;

  StreamSubscription<Position>? _positionStream;
  Timer? _alertTimer;
  DateTime _lastAlertTime = DateTime.fromMillisecondsSinceEpoch(0);

  HomeCubit({
    required this.locationService,
    required this.notificationService,
  }) : super(const HomeState());

  /// Initialize current location
  Future<void> init() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) return;

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.bestForNavigation,
    );

    emit(state.copyWith(
      currentLocation: LatLng(position.latitude, position.longitude),
    ));
  }

  /// Start monitoring: subscribe to location updates + timer-based alert
  Future<void> startMonitoring() async {
    emit(state.copyWith(monitoring: true));

    await _positionStream?.cancel();
    _alertTimer?.cancel();

    // Listen to live location updates
    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 5,
      ),
    ).listen((pos) {
      final LatLng newLocation = LatLng(pos.latitude, pos.longitude);
      final newMarkers = _buildMarkers(newLocation, state.destLat, state.destLng);

      double? newDistance;
      if (state.destLat != null && state.destLng != null) {
        newDistance = Geolocator.distanceBetween(
          pos.latitude,
          pos.longitude,
          state.destLat!,
          state.destLng!,
        );
      }

      final newPolyline = Polyline(
        polylineId: const PolylineId("path"),
        points: [...state.polylines.expand((p) => p.points), newLocation],
        color: const Color(0xFF1565C0),
        width: 4,
      );

      emit(state.copyWith(
        currentLocation: newLocation,
        markers: newMarkers,
        polylines: {newPolyline},
        distanceToDestination: newDistance,
      ));
    });

    // Timer to check alert even if user is stationary
    _alertTimer = Timer.periodic(const Duration(seconds: 2), (_) async {
      if (!state.monitoring || state.destLat == null || state.destLng == null || state.currentLocation == null) return;

      final distance = Geolocator.distanceBetween(
        state.currentLocation!.latitude,
        state.currentLocation!.longitude,
        state.destLat!,
        state.destLng!,
      );

      if (distance <= state.alertDistance) {
        final now = DateTime.now();
        if (now.difference(_lastAlertTime).inSeconds > 10) {
          _lastAlertTime = now;
          await notificationService.showNotification(
            title: "Destination Alert",
            body: "You are close to your destination 🚗",
          );
        }
      }
    });
  }

  /// Stop monitoring
  Future<void> stopMonitoring() async {
    emit(state.copyWith(monitoring: false));
    await _positionStream?.cancel();
    _positionStream = null;
    _alertTimer?.cancel();
    _alertTimer = null;
    _lastAlertTime = DateTime.fromMillisecondsSinceEpoch(0);
  }

  /// Change alert distance
  void changeAlertDistance(double newDistance) {
    emit(state.copyWith(alertDistance: newDistance));
  }

  /// Set destination and calculate initial distance
  void setDestination(double lat, double lng) {
    double? newDistance;
    if (state.currentLocation != null) {
      newDistance = Geolocator.distanceBetween(
        state.currentLocation!.latitude,
        state.currentLocation!.longitude,
        lat,
        lng,
      );
    }

    final markers = _buildMarkers(
      state.currentLocation ?? LatLng(lat, lng),
      lat,
      lng,
    );

    emit(state.copyWith(
      destLat: lat,
      destLng: lng,
      distanceToDestination: newDistance,
      markers: markers,
    ));
  }

  /// Build markers for current location & destination
  Set<Marker> _buildMarkers(LatLng current, double? destLat, double? destLng) {
    final markers = <Marker>{
      Marker(
        markerId: const MarkerId("current_location"),
        position: current,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
    };

    if (destLat != null && destLng != null) {
      markers.add(
        Marker(
          markerId: const MarkerId("destination"),
          position: LatLng(destLat, destLng),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      );
    }

    return markers;
  }

  @override
  Future<void> close() {
    _positionStream?.cancel();
    _alertTimer?.cancel();
    return super.close();
  }
}
