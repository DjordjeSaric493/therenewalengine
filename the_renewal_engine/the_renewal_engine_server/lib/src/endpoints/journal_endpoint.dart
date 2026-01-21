import 'package:serverpod/serverpod.dart';
import 'package:the_renewal_engine_server/src/generated/protocol.dart';
import 'package:serverpod_auth_server/serverpod_auth_server.dart';

class JournalEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // Čuvanje novog zapisa
  Future<void> saveEntry(Session session, String content) async {
    final authenticationInfo = await session.authenticated;
    final userId = authenticationInfo?.userId;
    if (userId == null) return;

    final entry = JournalEntry(
      userId: userId,
      timestamp: DateTime.now().toUtc(), // Serversko vreme zbog sinhronizacije
      content: content,
    );

    await JournalEntry.db.insertRow(session, entry);
  }

  // Dobavljanje istorije dnevnika
  Future<List<JournalEntry>> getMyEntries(Session session) async {
    final authenticationInfo = await session.authenticated;
    final userId = authenticationInfo
        ?.userId; //The getter 'userId' isn't defined for the type 'AuthenticationInfo'.
    if (userId == null) return [];

    return await JournalEntry.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.timestamp,
      orderDescending: true, // Najnoviji zapisi prvi
    );
  }
}
