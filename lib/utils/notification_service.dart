import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';

class NotificationService {
  static Future<void> initialize() async {
    await AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          channelKey: 'call_channel',
          channelName: 'Llamadas simuladas',
          channelDescription: 'Notificaciones de llamadas simuladas',
          defaultColor: Color(0xFF9D50DD),
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          locked: true,
        )
      ],
      debug: true,
    );

    // Optional: request permission on first run (Android).
    AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
      if (!isAllowed) {
        AwesomeNotifications().requestPermissionToSendNotifications();
      }
    });
  }

  static Future<void> showIncomingCall() async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: 1,
        channelKey: 'call_channel',
        title: 'Llamada entrante',
        body: 'Simulación de llamada',
        category: NotificationCategory.Call,
        fullScreenIntent: true,
        wakeUpScreen: true,
        autoDismissible: false,
      ),
      actionButtons: [
        NotificationActionButton(
          key: 'ACCEPT',
          label: 'Aceptar',
          color: Color(0xFF00C853),
        ),
        NotificationActionButton(
          key: 'DECLINE',
          label: 'Rechazar',
          color: Color(0xFFD50000),
        ),
      ],
    );
  }
}
