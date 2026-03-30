import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  final FirebaseMessaging _messaging =
      FirebaseMessaging.instance;

  Future<void> init() async {
    await requestPermission();
    await getToken();
    listenNotifications();
  }

  Future<void> requestPermission() async {
    NotificationSettings settings =
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    print("Permission: ${settings.authorizationStatus}");
  }

  Future<void> getToken() async {
    String? token =
    await _messaging.getToken();

    print("Device Token:");
    print(token);
  }

  void listenNotifications() {
    FirebaseMessaging.onMessage.listen(
          (RemoteMessage message) {
        print("Notification Received");

        print(message.notification?.title);
        print(message.notification?.body);
      },
    );
  }
}