import 'package:flutter/material.dart';
import '../models/weather.dart';

class CurrentWeather extends StatelessWidget {
  final Weather weather;
  const CurrentWeather({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              weather.cityName,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Text(
              "${weather.temperature}°C",
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Text(
              weather.condition.toUpperCase(),
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Text("Humidity"),
                    Text("${weather.humidity}%"),
                  ],
                ),
                Column(
                  children: [
                    const Text("Wind"),
                    Text("${weather.windSpeed} m/s"),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
