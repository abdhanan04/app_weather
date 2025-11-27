import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../models/weather.dart';
import '../widgets/current_weather.dart';


class WeatherScreen extends StatefulWidget {
const WeatherScreen({super.key});


@override
State<WeatherScreen> createState() => _WeatherScreenState();
}


class _WeatherScreenState extends State<WeatherScreen> {
final WeatherService _service = WeatherService();
Weather? _weather;
final TextEditingController _controller = TextEditingController();


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Weather App')),
body: Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
TextField(
controller: _controller,
decoration: const InputDecoration(
hintText: 'Enter city name', border: OutlineInputBorder()),
),
const SizedBox(height: 10),
ElevatedButton(
onPressed: () async {
final w = await _service.getCurrentWeather(_controller.text);
setState(() => _weather = w);
},
child: const Text('Search')),
const SizedBox(height: 20),
Expanded(
  child: _weather == null
      ? const Center(child: Text('Search for a city to see weather.'))
      : CurrentWeather(weather: _weather!),
),
],
),
),
);
}
}