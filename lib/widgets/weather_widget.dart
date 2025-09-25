import 'package:flutter/material.dart';
import 'package:my_portfolio/services/weather.service.dart';

class WeatherWidget extends StatefulWidget {
  final String city;
  final String apiKey;

  const WeatherWidget({
    Key? key,
    required this.city,
    required this.apiKey,
  }) : super(key: key);

  @override
  State<WeatherWidget> createState() => _WeatherWidgetState();
}

class _WeatherWidgetState extends State<WeatherWidget> {
  Weather? _weather;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    setState(() => _loading = true);
    try {
      final service = WeatherService(widget.apiKey);
      final weather = await service.fetchWeather(widget.city);
      setState(() {
        _weather = weather;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

 @override
Widget build(BuildContext context) {
  if (_loading) {
    return const Center(child: CircularProgressIndicator());
  }
  if (_weather == null) {
    return const Text(
      'Could not load weather',
      style: TextStyle(color: Colors.red),
    );
  }

  // Safe values
  final temp = _weather?.temperature ?? 0;
  final condition = _weather?.condition.toLowerCase() ?? 'unknown';

  Gradient bgGradient;
  IconData icon;

  if (condition.contains('cloud')) {
    bgGradient = const LinearGradient(
      colors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
    icon = Icons.cloud;
  } else if (condition.contains('rain')) {
    bgGradient = const LinearGradient(
      colors: [Color(0xFF667db6), Color(0xFF0082c8)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
    icon = Icons.umbrella;
  } else if (condition.contains('snow')) {
    bgGradient = const LinearGradient(
      colors: [Color(0xFF83a4d4), Color(0xFFb6fbff)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
    icon = Icons.ac_unit;
  } else if (condition.contains('sun') || condition.contains('clear')) {
    bgGradient = const LinearGradient(
      colors: [Color(0xFFf7971e), Color(0xFFffd200)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
    icon = Icons.wb_sunny;
  } else {
    bgGradient = const LinearGradient(
      colors: [Color(0xFF6a11cb), Color(0xFF2575fc)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
    icon = Icons.wb_cloudy;
  }

  return Container(
    margin: const EdgeInsets.symmetric(vertical: 8),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: bgGradient,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 6,
          offset: const Offset(2, 4),
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left side (temperature + condition)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${temp.toStringAsFixed(0)}°C',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              condition[0].toUpperCase() + condition.substring(1),
              style: const TextStyle(
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.city,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
          ],
        ),

        // Right side (icon)
        Icon(icon, size: 72, color: Colors.white),
      ],
    ),
  );
}
}