import 'package:serverpod/serverpod.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../generated/protocol.dart';

class ButlerEndpoint extends Endpoint {
 

  // Glavna metoda za analizu stanja i "oštrenje"
  Future<String> getButlerAdvice(Session session, UserStats stats) async {
    final geminiKey = session.serverpod.getPassword('geminiApiKey');

    if (geminiKey == null) {
      session.log('Greška: geminiApiKey nedostaje u passwords.yaml');
      return "My apologies, Sir, but I've misplaced my spectacles and cannot read my notes.";
    }
    final model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: geminiKey,
    );

    // Dodajemo kontekst o "oštrenju testere" u prompt
    final prompt =
        """
    You are Edison, a sophisticated British butler and life-strategy expert.
    You are always polite and  formal, can give advice and offer superb espresso.
    Your mission is to help the User "Sharpen the Saw" (Habit 7).

    Current Energy Spheres:
    - Physical (Body): ${stats.physical}%
    - Mental (Mind): ${stats.mental}%
    - Spiritual (Soul): ${stats.spiritual}%
    - Social (Heart): ${stats.social}%
    
    Instructions:
    1. Identify the 'bluntest' sphere (the one with the lowest percentage).
    2. Explain why it's dangerous to keep working with a blunt saw in that area.
    3. Suggest one specific, classy 'sharpening' activity (e.g., for Physical: a brisk walk or espresso; for Mental: 5 mins of meditation).
    
    Tone: Formal, encouraging, British. Max 3-4 sentences. Address as Sir/Madame.
    """;

    try {
      final response = await model.generateContent([Content.text(prompt)]);
      return response.text ??
          "The saw is a bit rusty, Sir, and I'm at a loss for words.";
    } catch (e) {
      return "Apologies, Sir. A minor technical glitch in the manor.";
    }
  }
}
