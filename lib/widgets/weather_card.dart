import 'package:flutter/material.dart';
import '../models/weather_model.dart';

class WeatherCard extends StatelessWidget {

  final Weather weather;

  const WeatherCard({super.key, required this.weather});

  IconData getWeatherIcon(String condition) {

    condition = condition.toLowerCase();

    if (condition.contains("cloud")) return Icons.cloud;
    if (condition.contains("rain")) return Icons.grain;
    if (condition.contains("snow")) return Icons.ac_unit;
    if (condition.contains("thunder")) return Icons.flash_on;
    if (condition.contains("clear")) return Icons.wb_sunny;

    return Icons.wb_cloudy;
  }

  Color getWeatherColor(String condition) {

    condition = condition.toLowerCase();

    if (condition.contains("cloud")) return Colors.blueGrey.shade200;
    if (condition.contains("rain")) return Colors.indigo.shade200;
    if (condition.contains("clear")) return Colors.orange.shade200;
    if (condition.contains("snow")) return Colors.lightBlue.shade100;

    return Colors.blue.shade100;
  }

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;

    double cityFont = screenWidth > 600 ? 32 : 26;
    double tempFont = screenWidth > 600 ? 50 : 40;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: getWeatherColor(weather.condition),
        borderRadius: BorderRadius.circular(15),
      ),

      child: Column(
        children: [

          /// CITY NAME
          Text(
            weather.cityName,
            style: TextStyle(
              fontSize: cityFont,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          /// WEATHER ICON
          Icon(
            getWeatherIcon(weather.condition),
            size: 80,
            color: Colors.white,
          ),

          const SizedBox(height: 10),

          /// TEMPERATURE
          Text(
            "${weather.temperature} °C",
            style: TextStyle(
              fontSize: tempFont,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 10),

          /// CONDITION
          Text(
            weather.condition,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 25),

          /// WEATHER DETAILS
          Row(
            children: [

              Expanded(
                child: Column(
                  children: [
                    const Icon(Icons.water_drop, color: Colors.white),
                    const SizedBox(height: 5),
                    const Text(
                      "Humidity",
                      style: TextStyle(color: Colors.white),
                    ),
                    Text(
                      "${weather.humidity}%",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Column(
                  children: [
                    const Icon(Icons.air, color: Colors.white),
                    const SizedBox(height: 5),
                    const Text(
                      "Wind",
                      style: TextStyle(color: Colors.white),
                    ),
                    Text(
                      "${weather.windSpeed} km/h",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),

            ],
          )

        ],
      ),
    );
  }
}