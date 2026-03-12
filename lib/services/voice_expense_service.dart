
import 'package:speech_to_text/speech_to_text.dart';

class VoiceExpenseService{

  final SpeechToText speech = SpeechToText();

  Future<String> startListening() async{

    bool available = await speech.initialize();

    if(!available) return "";

    await speech.listen();

    return "Listening...";
  }

}
