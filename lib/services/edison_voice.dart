import 'package:flutter_tts/flutter_tts.dart';

class EdisonVoice {
  final FlutterTts _tts = FlutterTts();

  Future<void> speak(String text) async {
    await _tts.setLanguage("en-GB"); // brit naglasak
    await _tts.setPitch(0.9); // gospocki glas
    await _tts.setSpeechRate(0.5); // smiren tempo
    await _tts.speak(text);
  }
}
