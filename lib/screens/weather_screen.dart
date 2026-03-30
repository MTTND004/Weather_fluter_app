import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/weather_provider.dart';
import '../widgets/weather_card.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {

  final TextEditingController cityController = TextEditingController();

  void fetchWeather() {

    final city = cityController.text;

    Provider.of<WeatherProvider>(
      context,
      listen: false,
    ).fetchWeather(city);

  }

  @override
  Widget build(BuildContext context) {

    final weatherProvider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            /// CITY INPUT
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                labelText: "Enter City",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// GET WEATHER BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: fetchWeather,
                child: const Text("Get Weather"),
              ),
            ),

            const SizedBox(height: 30),

            /// WEATHER DATA DISPLAY
            if (weatherProvider.weather != null)
              WeatherCard(
                weather: weatherProvider.weather!,
              )

          ],
        ),
      ),
    );
  }
}