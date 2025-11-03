import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../utils/notification_service.dart';
import 'incoming_call_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  final User user;

  const HomeScreen({super.key, required this.user});

  void simulateCall(BuildContext context) async {
    await NotificationService.showIncomingCall();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => IncomingCallScreen(user: user), // ✅ Pasamos el usuario
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bienvenido, ${user.username}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
          )
        ],
      ),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.phone_in_talk),
          label: const Text('Simular llamada'),
          onPressed: () => simulateCall(context),
        ),
      ),
    );
  }
}
