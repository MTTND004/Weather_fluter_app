import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/firebase_options.dart';
import 'package:weather_app/screens/login_screen.dart';
import 'package:weather_app/screens/post_screen.dart';
import 'package:weather_app/services/notification_service.dart';
import 'providers/weather_provider.dart';
import 'screens/weather_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize Notifications
  await NotificationService().init();

  runApp(
    ChangeNotifierProvider(
      create: (context) => WeatherProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // the below code is ok for small maps but we have a multiple screens that time we can use the roures code

    // return MaterialApp(
    //   debugShowCheckedModeBanner: false,
    //   title: 'Weather App',
    //   home: const WeatherScreen(),
    // );
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
      },
    );
  }
}