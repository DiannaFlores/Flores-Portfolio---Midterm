import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/weather.service.dart';

class WeatherLocationWidget extends StatefulWidget {
  final String apiKey;
  final String city;

  const WeatherLocationWidget({
    super.key,
    required this.apiKey,
    required this.city,
  });

  @override
  State<WeatherLocationWidget> createState() => _WeatherLocationWidgetState();
}

class _WeatherLocationWidgetState extends State<WeatherLocationWidget> {
  Weather? _weather;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    try {
      final service = WeatherService(widget.apiKey);
      final weather = await service.fetchWeather(widget.city);
      setState(() {
        _weather = weather;
        _loading = false;
      });
    } catch (e) {
      print("Error fetching weather: $e");
      setState(() => _loading = false);
    }
  }

  Future<void> _openMaps() async {
    final Uri url = Uri.parse("https://www.google.com/maps/place/${widget.city}");
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const CircularProgressIndicator();
    }

    if (_weather == null) {
      return const Text("Weather unavailable");
    }

    return InkWell(
      onTap: _openMaps,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.location_on, color: Colors.red),
          const SizedBox(width: 6),
          Text(
            widget.city,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 12),
          Icon(Icons.cloud, color: Colors.blue.shade400),
          const SizedBox(width: 4),
          Text(
            "${_weather!.temperature.toStringAsFixed(1)}°C, ${_weather!.condition}",
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}