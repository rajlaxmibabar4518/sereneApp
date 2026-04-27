import 'package:audioplayers/audioplayers.dart';

class MusicPlayer {
  static final _player = AudioPlayer();

  static Future<void> play() async {
    await _player.play(
      UrlSource(
        "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
      ),
    );
  }

  static Future<void> stop() async {
    await _player.stop();
  }
}