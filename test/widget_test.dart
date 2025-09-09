import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:location_alert_app/main.dart';
import 'package:location_alert_app/pages/home_page.dart';
import 'package:location_alert_app/pages/intro_screen.dart';

void main() {
  // Group tests related to the main app flow.
  group('App startup flow', () {
    // This test verifies that the app correctly navigates to the intro screen on the first launch.
    testWidgets('App navigates to IntroScreen on first launch', (WidgetTester tester) async {
      // Mock shared preferences to simulate a first-time user scenario.
      // This is crucial for controlling app state in tests.
      SharedPreferences.setMockInitialValues({});

      // Call the main function asynchronously.
      // We use `pumpAndSettle` to wait for all asynchronous tasks
      // (like shared preferences and notification initialization) to complete.
      await main();
      await tester.pumpAndSettle();

      // Verify that the IntroScreen widget is displayed.
      expect(find.byType(IntroScreen), findsOneWidget);
      // Verify that the HomePage is not displayed.
      expect(find.byType(HomePage), findsNothing);
    });

    // This test verifies that the app navigates to the home page on subsequent launches.
    testWidgets('App navigates to HomePage on subsequent launches', (WidgetTester tester) async {
      // Mock shared preferences to simulate a returning user.
      // By setting 'is_first_launch' to false, we mimic a previous session.
      SharedPreferences.setMockInitialValues({
        'is_first_launch': false,
      });

      // Call the main function and wait for all asynchronous tasks to complete.
      await main();
      await tester.pumpAndSettle();

      // Verify that the HomePage widget is displayed.
      expect(find.byType(HomePage), findsOneWidget);
      // Verify that the IntroScreen is not displayed.
      expect(find.byType(IntroScreen), findsNothing);
    });
  });
}
