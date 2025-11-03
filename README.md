# 🌦 Weather App
Phan Thi Chi- 22git


https://github.com/user-attachments/assets/8578a1b3-7e67-4f50-ae58-fb10793e3f4b


A Flutter application that fetches and displays live weather data based on the user's geolocation.

## Features

- 📍 **Geolocation-based Weather**: Automatically detects your location and shows local weather
- 🔍 **City Search**: Search for weather in any city worldwide
- 🌡️ **Detailed Weather Info**: Temperature, humidity, wind speed, pressure, and more
- 🎨 **Beautiful UI**: Modern, gradient-based design with smooth animations
- 📱 **Responsive**: Works on both Android and iOS devices

## Technical Stack

### Dependencies
- **geolocator**: For accessing device location
- **http**: For making API requests to weather service
- **FutureBuilder**: For handling asynchronous weather data
- **JSON parsing**: For processing weather API responses

### Architecture
- **Model-View-Service Pattern**
  - `models/`: Data models (WeatherModel)
  - `screens/`: UI screens (WeatherScreen)
  - `services/`: Business logic (WeatherService)
  - `widgets/`: Reusable UI components

## Setup Instructions

### 1. Install Flutter
Make sure you have Flutter installed. If not, visit [flutter.dev](https://flutter.dev/docs/get-started/install)

### 2. Get Weather API Key
1. Visit [OpenWeatherMap](https://openweathermap.org/api)
2. Sign up for a free account
3. Get your API key from the dashboard
4. Replace `YOUR_API_KEY_HERE` in `lib/services/weather_service.dart` with your actual API key:

```dart
static const String _apiKey = 'your_actual_api_key_here';
```

### 3. Install Dependencies
```bash
flutter pub get
```

### 4. Run the App
```bash
# For Android
flutter run

# For iOS
flutter run

# For specific device
flutter run -d <device_id>
```

## Permissions

### Android
The app requires the following permissions (already configured in `AndroidManifest.xml`):
- `ACCESS_FINE_LOCATION`: For precise location
- `ACCESS_COARSE_LOCATION`: For approximate location
- `INTERNET`: For API calls

### iOS
Location permissions are configured in `Info.plist`:
- `NSLocationWhenInUseUsageDescription`: Location access while using the app
- `NSLocationAlwaysUsageDescription`: Background location access

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── models/
│   └── weather_model.dart        # Weather data model
├── screens/
│   └── weather_screen.dart       # Main weather screen
├── services/
│   └── weather_service.dart      # Weather API service
└── widgets/
    ├── weather_info_card.dart    # Main weather card widget
    └── weather_detail_item.dart  # Weather detail item widget
```

## Features Breakdown

### 1. Geolocation
- Uses `geolocator` package to get current position
- Handles location permission requests
- Error handling for denied permissions

### 2. Weather API Integration
- Uses OpenWeatherMap API
- Fetches weather by coordinates (lat/long)
- Fetches weather by city name
- Parses JSON responses

### 3. FutureBuilder
- Manages asynchronous weather data loading
- Shows loading indicator while fetching
- Displays error messages on failure
- Updates UI when data is available

### 4. UI Components
- **Weather Info Card**: Shows main weather info with gradient background
- **Weather Details**: Grid layout with detailed metrics
- **Search Bar**: Allows searching for any city
- **Location Button**: Quick access to current location weather

## API Response Example

```json
{
  "name": "London",
  "main": {
    "temp": 15.5,
    "feels_like": 14.2,
    "temp_min": 13.0,
    "temp_max": 17.0,
    "pressure": 1013,
    "humidity": 72
  },
  "weather": [
    {
      "description": "partly cloudy",
      "icon": "02d"
    }
  ],
  "wind": {
    "speed": 3.5
  }
}
```

## Screenshots Description

The app includes:
1. **Main Screen**: Large weather card with temperature and icon
2. **Search Functionality**: Search bar at the top
3. **Weather Details**: Grid showing additional weather metrics
4. **Location Button**: App bar button to refresh with current location

## Error Handling

The app handles various errors:
- Location services disabled
- Location permissions denied
- Network errors
- Invalid API key
- City not found
- API request failures

## Future Enhancements

Potential features to add:
- [ ] 5-day weather forecast
- [ ] Weather alerts and notifications
- [ ] Multiple location favorites
- [ ] Weather maps
- [ ] Unit conversion (Celsius/Fahrenheit)
- [ ] Dark mode support
- [ ] Offline caching

## Contributing

Feel free to fork this project and submit pull requests for any improvements!

## License

This project is open source and available under the MIT License.

## Credits

- Weather data provided by [OpenWeatherMap](https://openweathermap.org/)
- Built with [Flutter](https://flutter.dev/)
