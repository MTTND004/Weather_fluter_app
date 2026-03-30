import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherProvider extends ChangeNotifier {

  final WeatherService _service = WeatherService();

  Weather? weather;
  bool isLoading = false;
  String? error;

  Future<void> fetchWeather(String city) async {

    try {

      isLoading = true;
      error = null;

      notifyListeners();

      final data = await _service.getWeather(city);

      weather = data;

    } catch (e) {

      error = "City not found";

    }

    isLoading = false;

    notifyListeners();
  }
}