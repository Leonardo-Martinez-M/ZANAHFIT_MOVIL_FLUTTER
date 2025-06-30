import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class CustomNotificacionService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> showDistanceNotification() async {
    // Configuración para Android
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'distance_channel_id',
      'Distance Tracker',
      channelDescription: 'Notifica cuando se alcanza la meta de distancia',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    const NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
    );

    await _notificationsPlugin.show(
      0,
      '❤️‍🔥¡Primera meta alcanzada!❤️‍🔥',
      'Has recorrido mas de 400 pasos. ¡Sigue así!',
      platformDetails,
    );
  }

  // --- NUEVA FUNCIÓN PARA LA NOTIFICACIÓN DE BIENVENIDA ---
  static Future<void> showWelcomeNotification(String userName) async {
    // Configuración para Android
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'welcome_channel_id',
      'Canal de Bienvenida',
      channelDescription: 'Notificaciones de bienvenida al iniciar sesión',
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
    );

    // Detalles de la plataforma (aquí solo usamos Android)
    const NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
    );

    final String title = '🥰 ¡Hola, $userName!';
    final String body =
        '¡Ya  te extrañaba mi amor! Tu sesión ha sido iniciada con éxito.';

    await _notificationsPlugin.show(
      1,
      title,
      body,
      platformDetails,
    );
  }
}
