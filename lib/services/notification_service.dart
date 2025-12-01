import 'package:firebase_messaging/firebase_messaging.dart';


class NotificationService {
  static FirebaseMessaging messaging = FirebaseMessaging.instance;

  static Future<void> initNotifications() async {
    // Solicitar permiso
    await messaging.requestPermission();

    // Obtener token único del dispositivo
    final token = await messaging.getToken();
    print("🔑 TOKEN FCM => $token");

    // Escuchar notificaciones en primer plano
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("📩 Notificación recibida: ${message.notification?.title}");
    });
  }
}
