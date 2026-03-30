import 'dart:convert';
import '../models/weather_model.dart';
import 'package:http/http.dart' as http;
class WeatherService {

  final String apiKey = "3f6b47d72ec4a272db60260d3d54a5b7";

  Future<Weather> getWeather(String city) async {

    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      final jsonData = jsonDecode(response.body);

      return Weather.fromJson(jsonData);

    } else {

      throw Exception("Failed to load weather");

    }
  }

}