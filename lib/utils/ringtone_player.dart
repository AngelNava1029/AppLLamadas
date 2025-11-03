import 'package:audioplayers/audioplayers.dart';

class RingtonePlayer {
  final AudioPlayer _audioPlayer = AudioPlayer();

  Future<void> playRingtone() async {
    await _audioPlayer.play(AssetSource('audio/call_tone.wav'));
  }

  Future<void> stop() async {
    await _audioPlayer.stop();
  }
}
