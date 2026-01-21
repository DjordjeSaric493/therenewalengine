import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import 'package:serverpod_auth_server/serverpod_auth_server.dart';

class SphereLogEndpoint extends Endpoint {
  // Upis novog loga
  Future<void> logSpheres(Session session, SphereLog log) async {
    final authenticationInfo = await session.authenticated;
    final userId = authenticationInfo?.userId;
    if (userId == null) throw Exception('Not authenticated');
    final logWithUser = log.copyWith(
      userId: userId,
      timestamp: DateTime.now().toUtc(),
    ); //AVOID TRAVELLER'S PARADOX!!!!
    await SphereLog.db.insertRow(session, logWithUser);
  }

  // Čitanje logova za korisnika u datom periodu
  Future<List<SphereLog>> getSphereLogs(
    Session session,
    DateTime from,
    DateTime to,
  ) async {
    final authenticationInfo = await session.authenticated;
    final userId = authenticationInfo?.userId;
    if (userId == null) {
      // Opciono: session.log('Neprijavljen pristup podacima');
      return [];
    }
    return await SphereLog.db.find(
      session,
      where: (t) => t.userId.equals(userId) & t.timestamp.between(from, to),
      orderBy: (t) => t.timestamp,
    );
  }

  Future<UserStats?> getAggregatedStats(Session session, int days) async {
    final authenticationInfo = await session.authenticated;
    final userId = authenticationInfo?.userId;

    //izračunaj datum
    var startDate = DateTime.now().toUtc().subtract(Duration(days: days));

    //izvuci sve logove iz tog perioda
    var logs = await SphereLog.db.find(
      session,
      where: (t) => t.userId.equals(userId) & (t.timestamp >= startDate),
    );
    if (logs.isEmpty) return null;

    //saveri vrednosti
    double physicalSum = 0;
    double mentalSum = 0;
    double spiritualSum = 0;
    double socialSum = 0;

    for (var log in logs) {
      physicalSum += log.physical;
      mentalSum += log.mental;
      spiritualSum += log.spiritual;
      socialSum += log.social;
    }

    return UserStats(
      userInfoId: userId!,
      physical: (physicalSum / logs.length),
      mental: (mentalSum / logs.length),
      spiritual: (spiritualSum / logs.length),
      social: (socialSum / logs.length),
      lastUpdated: DateTime.now().toUtc(),
      lastNote: 'Averaged over last $days days',
    );
  }
}
