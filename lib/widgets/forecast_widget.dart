// lib/widgets/forecast_widget.dart
import 'package:flutter/material.dart';
import '../models/forecast_day.dart';

class ForecastWidget extends StatelessWidget {
  final List<ForecastDay> forecast;
  const ForecastWidget({super.key, required this.forecast});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            '5-Day Forecast',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: forecast.length,
            itemBuilder: (context, index) {
              final day = forecast[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  width: 120,
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(day.date.split(' ')[0],
                          style: const TextStyle(fontSize: 14)),
                      const SizedBox(height: 10),
                      Text('${day.temp}°C',
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(
                        day.condition,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12),
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
