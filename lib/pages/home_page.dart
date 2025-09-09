// lib/pages/home_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../cubits/home/home_cubit.dart';
import '../cubits/home/home_state.dart';
import '../pages/map_page.dart';
import '../pages/widgets/CustomElevatedButton.dart';
import '../utils/AppAssets.dart';
import '../utils/AppColors.dart';

class HomePage extends StatelessWidget {
  static const routeName = 'home';
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();

        return Scaffold(
          backgroundColor: AppColors.lightBlue,
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: height * 0.01),
                  // Home Image
                  Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(28)),
                    child: SvgPicture.asset(
                      AppAssets.home,
                      width: height * 0.25,
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  // Google Map
                  Container(
                    height: height * 0.3,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(28)),
                    child: GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: state.currentLocation ?? const LatLng(0, 0),
                        zoom: 15,
                      ),
                      markers: state.markers,
                      polylines: state.polylines,
                      myLocationEnabled: true,
                      myLocationButtonEnabled: false,
                      zoomControlsEnabled: false,
                    ),
                  ),
                  SizedBox(height: height * 0.04),
                  // Pick/Change Destination
                  CustomElevatedButton(
                    textButton: state.destLat == null ? "Pick Destination" : "Change Destination",
                    onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => MapPage()),
                      );
                      if (result != null) {
                        cubit.setDestination(result['lat'], result['lng']);
                      }
                    },
                  ),
                  SizedBox(height: height * 0.01),
                  // Distance Text
                  Text(
                    state.destLat == null
                        ? "No destination selected"
                        : state.distanceToDestination == null
                        ? "Calculating distance..."
                        : "Distance: ${state.distanceToDestination!.toStringAsFixed(0)} m",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: height * 0.01),
                  // Alert Distance Dropdown
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Alert Distance: "),
                      DropdownButton<double>(
                        value: state.alertDistance,
                        items: [50, 100, 250, 500, 1000, 2000, 3000].map((e) {
                          return DropdownMenuItem<double>(
                            value: e.toDouble(),
                            child: Text("$e meters"),
                          );
                        }).toList(),
                        onChanged: state.monitoring
                            ? null
                            : (value) {
                          if (value != null) {
                            cubit.changeAlertDistance(value);
                          }
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.02),
                  // Start / Stop Monitoring Buttons
                  state.monitoring
                      ? CustomElevatedButton(
                    buttonColor: Colors.redAccent,
                    onPressed: cubit.stopMonitoring,
                    textButton: "Stop Monitoring",
                  )
                      : CustomElevatedButton(
                    onPressed: state.destLat == null
                        ? null
                        : () {
                      cubit.startMonitoring();
                    },
                    textButton: "Start Monitoring",
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
