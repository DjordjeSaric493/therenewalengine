import 'package:serverpod/serverpod.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:serverpod_auth_server/serverpod_auth_server.dart';
import '../generated/protocol.dart';

class ButlerEndpoint extends Endpoint {
  // Glavna metoda za analizu stanja i "oštrenje"
  Future<String> getButlerAdvice(Session session, UserStats stats) async {
    final authInfo = await session.authenticated;
    final userId = authInfo?.userId;
    if (userId == null) return "Sir, I don't recognize you.";

    final lastJournal = await JournalEntry.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.timestamp,
      orderDescending: true, // Najnoviji prvi
    );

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

    User's latest journal entry: "${lastJournal?.content ?? 'The user has not written anything today.'}"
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

  Future<String> getWeeklyInsights(Session session) async {
    final authenticationInfo = await session.authenticated;
    final userId = authenticationInfo?.userId;
    if (userId == null)
      return "I cannot provide insights without knowing who you are, Sir.";

    final geminiKey = session.serverpod.getPassword('geminiApiKey');
    if (geminiKey == null)
      return "My apologies, Sir, but I've misplaced my spectacles (API Key missing).";

    final now = DateTime.now();
    final sevenDaysAgo = now.subtract(Duration(days: 7));

    final logs = await SphereLog.db.find(
      session,
      where: (t) => t.userId.equals(userId) & (t.timestamp >= sevenDaysAgo),
      orderBy: (t) => t.timestamp,
    );

    if (logs.isEmpty)
      return "It seems we have no records for this week, Sir. Shall we start logging?";

    // Construct a summary for Gemini
    final summary = logs
        .map(
          (log) =>
              "Date: ${log.timestamp.toIso8601String()}, Physical: ${log.physical}, Mental: ${log.mental}, Spiritual: ${log.spiritual}, Social: ${log.social}",
        )
        .join("\n");

    final model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: geminiKey,
    );

    final prompt =
        """
    You are Edison, the butler. Analyze these daily energy logs for the past week:
    $summary
    
    Identify 1-2 key trends or insights (e.g., "Your mental energy peaked on Tuesday" or "Social energy has been low").
    Keep it brief (max 2 sentences), encouraging, and formal.
    """;

    try {
      final response = await model.generateContent([Content.text(prompt)]);
      return response.text ??
          "I have analyzed the logs but found nothing of note, Sir.";
    } catch (e) {
      return "I encountered a difficulty analyzing the archives, Sir.";
    }
  }
}
