import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:location_alert_app/cubits/home/home_cubit.dart';
import 'package:location_alert_app/pages/home_page.dart';
import 'package:location_alert_app/pages/intro_screen.dart';
import 'package:location_alert_app/services/location_service.dart';
import 'package:location_alert_app/services/notification_service.dart';
import 'package:location_alert_app/utils/BlocObserver.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final locationService = LocationService();
  final notificationService = NotificationService();
  await notificationService.initNotifications();
  await notificationService.requestPermissions();
  Bloc.observer = MyBlocObserver();

  runApp(MyApp(
    locationService: locationService,
    notificationService: notificationService,
  ));
}

class MyApp extends StatelessWidget {
  final LocationService locationService;
  final NotificationService notificationService;

  const MyApp({
    super.key,
    required this.locationService,
    required this.notificationService,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>(
          create: (_) => HomeCubit(
            locationService: locationService,
            notificationService: notificationService,
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Location Alarm',
        theme: ThemeData(primarySwatch: Colors.blue),
        initialRoute: IntroScreen.routeName,
        routes: {
          HomePage.routeName: (context) => const HomePage(),
          IntroScreen.routeName: (context) => const IntroScreen(),
        },
      ),
    );
  }
}
