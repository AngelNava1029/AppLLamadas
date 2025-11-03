import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../utils/ringtone_player.dart';
import 'active_call_screen.dart';

class IncomingCallScreen extends StatefulWidget {
  final User user; // ✅ Nuevo parámetro

  const IncomingCallScreen({super.key, required this.user});

  @override
  State<IncomingCallScreen> createState() => _IncomingCallScreenState();
}

class _IncomingCallScreenState extends State<IncomingCallScreen> {
  final RingtonePlayer ringtonePlayer = RingtonePlayer();

  @override
  void initState() {
    super.initState();
    ringtonePlayer.playRingtone(); // 🔊 Empieza tono de llamada
  }

  @override
  void dispose() {
    ringtonePlayer.stop(); // 🔇 Detiene el tono
    super.dispose();
  }

  void _acceptCall() {
    ringtonePlayer.stop();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ActiveCallScreen(user: widget.user), // ✅ Pasamos el usuario
      ),
    );
  }

  void _rejectCall() {
    ringtonePlayer.stop();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('assets/avatar.png'),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Llamada entrante",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.user.username, // ✅ Muestra el nombre real
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FloatingActionButton(
                      heroTag: "reject",
                      backgroundColor: Colors.red,
                      onPressed: _rejectCall,
                      child: const Icon(Icons.call_end, size: 32),
                    ),
                    FloatingActionButton(
                      heroTag: "accept",
                      backgroundColor: Colors.green,
                      onPressed: _acceptCall,
                      child: const Icon(Icons.call, size: 32),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
