import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class UserstatEndpoint extends Endpoint {
  //čuvam/ažuriram state korisnika
  Future<void> saveStats(Session session, UserStats stats) async {
    //proveri jel postoji zapis za usera
    var existingStats = await UserStats.db.findFirstRow(
      session,
      where: (t) => t.userInfoId.equals(stats.userInfoId),
    );

    if (existingStats == null) {
      await UserStats.db.insertRow(session, stats);
    } else {
      stats.id = existingStats.id;
      await UserStats.db.updateRow(session, stats);
    }
  }

  Future<UserStats?> getMyStats(Session session, int userInfoId) async {
    return await UserStats.db.findFirstRow(
      session,
      where: (t) => t.userInfoId.equals(userInfoId),
    );
  }
}
