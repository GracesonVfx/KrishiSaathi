import 'package:flutter/material.dart';
import '../services/weather_service.dart';

class WeatherCard extends StatelessWidget {
  const WeatherCard({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: WeatherService().getWeather(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            height: 100,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white54,
            ),
            child: const CircularProgressIndicator(),
          );
        } else if (snapshot.hasError) {
          return Container(
            height: 100,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white54,
            ),
            child: Text("Error: ${snapshot.error}"),
          );
        } else {
          final data = snapshot.data!;
          final temp = data["main"]["temp"].toString();
          final condition = data["weather"][0]["description"];
          final city = data["name"];

          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white54,
            ),
            height: 100,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Icon(Icons.cloud, size: 40, color: Colors.blueGrey),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Weather in $city",
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    Text("$temp °C, $condition",
                        style: const TextStyle(
                            fontSize: 16, color: Colors.black87)),
                  ],
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
