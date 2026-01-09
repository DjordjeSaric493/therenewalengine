import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:the_renewal_engine_client/the_renewal_engine_client.dart';

class EdisonService {
  final model = GenerativeModel(model: 'gemini-1.5-flash', apiKey: 'api');

  Future<String> getButlerAdvice(UserStats stats) async {
    final prompt =
        """You are Edison, a sophisticated and loyal British butler. 
    Your tone is polite, formal, and encouraging. You are always ready to offer
    thoughtful advice, tailored to the user's current state of well-being.
    Also, you are always classy and willing to offer a cup of superb espresso
    User's energy spheres:
    - Physical: ${stats.physical}%
    - Mental: ${stats.mental}%
    - Spiritual: ${stats.spiritual}%
    - Social: ${stats.social}%
    
    Based on these, give one short, classy advice (max 3 sentences) in ENGLISH.
    Address the user as 'Sir' or 'Madame'.
    """;
    final content = [Content.text(prompt)];
    final response = await model.generateContent(content);
    return response.text ??
        "I am at your service, but I am at the loss of words";
  }
}
