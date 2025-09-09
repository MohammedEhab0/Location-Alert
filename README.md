# Location Alarm App

A simple and elegant Flutter application that acts as a location-based alarm. The app allows a user to set a destination on a map and receive a local notification when they are within a specific distance of that location.

Ideal for travelers who want to be alerted when they are nearing a bus station, train stop, or any other point of interest.

<br>

## ✨ Features

- **Destination Picking:** Use an interactive Google Map to select a precise destination.
- **Real-time Distance Tracking:** A mini-map on the home screen shows your current location and the selected destination, and provides a live update of the distance in meters.
- **Path Tracing:** The mini-map traces your path with a polyline as you move, giving you a clear visual of your journey.
- **Customizable Alert Distance:** Select from a list of predefined distances (e.g., 50m, 100m, 500m) for the proximity alert.
- **Persistent Notifications:** The "Wake Up" notification remains active until you manually stop the alarm, ensuring you don't miss it.
- **Background Monitoring:** Continues to monitor your location and alert you even when the app is in the background.

<br>

## 🚀 Getting Started

### Prerequisites

-   Flutter SDK installed on your machine.
-   A device or emulator with Google Play Services.

### Installation

1.  Clone the repository:
    ```sh
    git clone [your_repository_url]
    cd location_alert_app
    ```
2.  Install the required dependencies:
    ```sh
    flutter pub get
    ```

### 🔑 API Key Setup

This application uses the Google Maps Platform. You must enable the **Maps SDK for Android** and get an API key.

1.  Obtain an API key from the [Google Cloud Console](https://console.cloud.google.com/).
2.  Open your `android/app/src/main/AndroidManifest.xml` file.
3.  Inside the `<application>` tag, add the following `<meta-data>` tag, replacing `YOUR_API_KEY_HERE` with your actual API key.

```xml
<application
    ...
    android:icon="@mipmap/ic_launcher">

    <meta-data
        android:name="com.google.android.geo.API_KEY"
        android:value="YOUR_API_KEY_HERE" />

    <activity ...>
    ...
    </activity>
</application>

<br>

📱 Usage

    Run the app on your device or emulator:
    Bash

    flutter run

    On the home screen, tap "Pick Destination" to open the full-screen map.

    Tap on any location on the map to set it as your destination, then tap the ✓ button to confirm.

    Select your desired alert distance from the dropdown menu.

    Tap "Start Monitoring". The app will now track your location in the background.

    A "Stop Monitoring" button will appear. Tap it to stop the alarm and cancel the notification at any time.

<br>

📦 Dependencies

The app relies on the following packages:

    Maps_flutter for interactive maps.

    geolocator for background location services and distance calculations.

    flutter_local_notifications for local notifications.

<br>

📂 Project Structure

    lib/pages/: Contains the main UI screens (HomePage, MapPage).

    lib/services/: Contains the core logic for location and notifications (LocationService, NotificationService).

    lib/utils/: Contains utility classes and assets (AppAssets, AppColors).

    lib/pages/widgets/: Contains reusable custom widgets (CustomElevatedButton).