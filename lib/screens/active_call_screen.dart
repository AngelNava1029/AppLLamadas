import 'package:flutter/material.dart';
import '../models/user_model.dart';

class ActiveCallScreen extends StatefulWidget {
  final User user; // ✅ Requerimos el usuario

  const ActiveCallScreen({super.key, required this.user});

  @override
  State<ActiveCallScreen> createState() => _ActiveCallScreenState();
}

class _ActiveCallScreenState extends State<ActiveCallScreen> {
  late Stopwatch _stopwatch;
  String _elapsedTime = "00:00";

  @override
  void initState() {
    super.initState();
    _stopwatch = Stopwatch()..start();
    _updateTimer();
  }

  void _updateTimer() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 1));
      setState(() {
        final seconds = _stopwatch.elapsed.inSeconds;
        final minutes = seconds ~/ 60;
        final remainingSeconds = seconds % 60;
        _elapsedTime =
            "${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}";
      });
    }
  }

  void _endCall() {
    _stopwatch.stop();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.user.username, // ✅ Muestra nombre del usuario
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              _elapsedTime,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 32,
              ),
            ),
            const SizedBox(height: 60),
            FloatingActionButton(
              backgroundColor: Colors.red,
              onPressed: _endCall,
              child: const Icon(Icons.call_end, size: 32),
            ),
          ],
        ),
      ),
    );
  }
}
