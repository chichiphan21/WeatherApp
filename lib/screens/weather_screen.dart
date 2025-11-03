import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';
import '../widgets/weather_info_card.dart';
import '../widgets/weather_detail_item.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _cityController = TextEditingController();
  Future<WeatherModel>? _weatherFuture;

  @override
  void initState() {
    super.initState();
    _loadWeatherByLocation();
  }

  void _loadWeatherByLocation() async {
    setState(() {
      _weatherFuture = _getWeatherData();
    });
  }

  Future<WeatherModel> _getWeatherData() async {
    try {
      Position position = await _weatherService.getCurrentLocation();
      return await _weatherService.getWeatherByLocation(
        position.latitude,
        position.longitude,
      );
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  void _searchWeatherByCity() {
    if (_cityController.text.isNotEmpty) {
      setState(() {
        _weatherFuture = _weatherService.getWeatherByCity(_cityController.text);
      });
      _cityController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: _loadWeatherByLocation,
            tooltip: 'Use current location',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.blue[700],
            child: TextField(
              controller: _cityController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search city...',
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear, color: Colors.white),
                  onPressed: () => _cityController.clear(),
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(0.2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
              ),
              onSubmitted: (_) => _searchWeatherByCity(),
            ),
          ),
          // Weather data
          Expanded(
            child: FutureBuilder<WeatherModel>(
              future: _weatherFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.red[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Error',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.red[700],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            snapshot.error.toString(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton.icon(
                            onPressed: _loadWeatherByLocation,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Retry'),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (snapshot.hasData) {
                  final weather = snapshot.data!;
                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          // Main weather card
                          WeatherInfoCard(weather: weather),
                          const SizedBox(height: 24),
                          // Weather details
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Weather Details',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: WeatherDetailItem(
                                        icon: Icons.thermostat,
                                        label: 'Feels Like',
                                        value:
                                            '${weather.feelsLike.toStringAsFixed(1)}°C',
                                      ),
                                    ),
                                    Expanded(
                                      child: WeatherDetailItem(
                                        icon: Icons.water_drop,
                                        label: 'Humidity',
                                        value: '${weather.humidity}%',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: WeatherDetailItem(
                                        icon: Icons.air,
                                        label: 'Wind Speed',
                                        value: '${weather.windSpeed} m/s',
                                      ),
                                    ),
                                    Expanded(
                                      child: WeatherDetailItem(
                                        icon: Icons.compress,
                                        label: 'Pressure',
                                        value: '${weather.pressure} hPa',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: WeatherDetailItem(
                                        icon: Icons.arrow_downward,
                                        label: 'Min Temp',
                                        value:
                                            '${weather.tempMin.toStringAsFixed(1)}°C',
                                      ),
                                    ),
                                    Expanded(
                                      child: WeatherDetailItem(
                                        icon: Icons.arrow_upward,
                                        label: 'Max Temp',
                                        value:
                                            '${weather.tempMax.toStringAsFixed(1)}°C',
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  return const Center(
                    child: Text('No weather data available'),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
