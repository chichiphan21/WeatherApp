# 🚀 Setup Instructions for Weather App

## Prerequisites
- Flutter SDK installed (3.0.0 or higher)
- Android Studio / Xcode for device emulators
- VS Code or Android Studio with Flutter/Dart plugins

## Step-by-Step Setup

### 1. ✅ Dependencies Installed
Dependencies have been installed. If you need to reinstall:
```bash
flutter pub get
```

### 2. 🔑 Get Your Weather API Key

**IMPORTANT:** You need to get a free API key from OpenWeatherMap:

1. Go to: https://openweathermap.org/api
2. Click "Sign Up" (top right)
3. Create a free account
4. Go to "API keys" in your dashboard
5. Copy your API key

### 3. 📝 Add Your API Key

Open `lib/services/weather_service.dart` and replace the API key:

```dart
// Line 9 - Replace YOUR_API_KEY_HERE with your actual API key
static const String _apiKey = 'your_actual_api_key_here';
```

**Example:**
```dart
static const String _apiKey = 'abc123def456ghi789jkl012mno345pqr';
```

### 4. 📱 Platform-Specific Setup

#### For Android:
Location permissions are already configured in:
- `android/app/src/main/AndroidManifest.xml`

#### For iOS:
Location permissions are already configured in:
- `ios/Runner/Info.plist`

### 5. 🏃 Run the App

#### Check available devices:
```bash
flutter devices
```

#### Run on any available device:
```bash
flutter run
```

#### Run on specific device:
```bash
# For Android emulator
flutter run -d android

# For iOS simulator (macOS only)
flutter run -d ios

# For Chrome (web)
flutter run -d chrome
```

### 6. 🧪 Test the App

When the app launches:
1. **Grant Location Permission** when prompted
2. The app will automatically fetch weather for your current location
3. Use the search bar to look up weather in other cities
4. Click the location icon to refresh with current location

## 🔍 Project Structure

```
lib/
├── main.dart                      # App entry point
├── models/
│   └── weather_model.dart        # Weather data model
├── screens/
│   └── weather_screen.dart       # Main weather screen
├── services/
│   └── weather_service.dart      # Weather API service (ADD API KEY HERE!)
└── widgets/
    ├── weather_info_card.dart    # Main weather display
    └── weather_detail_item.dart  # Weather detail items
```

## ⚠️ Troubleshooting

### API Key Issues
**Error:** "Invalid API key"
- **Solution:** Make sure you replaced `YOUR_API_KEY_HERE` with your actual API key
- **Note:** New API keys may take 10-15 minutes to activate

### Location Permission Issues
**Error:** "Location services are disabled" or "Location permissions are denied"
- **Android:** Go to Settings > Apps > Weather App > Permissions > Location > Allow
- **iOS:** Go to Settings > Weather App > Location > While Using the App

### Build Issues
If you encounter build errors:
```bash
# Clean the build
flutter clean

# Get dependencies again
flutter pub get

# Run the app
flutter run
```

### Network Issues
**Error:** "Failed to load weather data"
- Check your internet connection
- Verify API key is correct
- Check if OpenWeatherMap API is accessible in your region

## 🎨 Features

- ✅ Real-time weather data based on GPS location
- ✅ Search weather by city name
- ✅ Beautiful gradient UI
- ✅ Detailed weather information:
  - Temperature (current, min, max)
  - Feels like temperature
  - Humidity
  - Wind speed
  - Pressure
  - Weather description with icon

## 📊 Technical Requirements Fulfilled

✅ **geolocator** - For getting user's current location
✅ **http** - For making API requests
✅ **FutureBuilder** - For handling asynchronous weather data
✅ **JSON parsing** - For processing API responses

## 🚀 Quick Start Commands

```bash
# Navigate to project directory
cd "/Volumes/Workspace/Uni/4-1/Đa nền tảng/Weather App"

# Install dependencies (already done)
flutter pub get

# Run app
flutter run
```

## 📖 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [OpenWeatherMap API Docs](https://openweathermap.org/api)
- [Geolocator Package](https://pub.dev/packages/geolocator)
- [HTTP Package](https://pub.dev/packages/http)

## 💡 Next Steps

After basic setup:
1. Add your API key to `lib/services/weather_service.dart`
2. Run the app with `flutter run`
3. Test location permission
4. Test city search feature
5. Enjoy your weather app! 🌦️

---

**Need Help?**
- Check the detailed README.md for more information
- Ensure all prerequisites are installed
- Verify API key is valid and active
