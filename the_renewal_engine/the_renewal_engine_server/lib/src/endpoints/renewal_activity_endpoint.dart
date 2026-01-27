import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_server/serverpod_auth_server.dart';
import '../generated/protocol.dart';

class RenewalActivityEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<void> addActivity(Session session, RenewalActivity activity) async {
    final authInfo = await session.authenticated;
    final userId = authInfo?.userId;
    if (userId == null) return;

    activity.userInfoId = userId;
    await RenewalActivity.db.insertRow(session, activity);
  }

  Future<List<RenewalActivity>> getTodayActivities(Session session) async {
    final authInfo = await session.authenticated;
    final userId = authInfo?.userId;
    if (userId == null) return [];

    final now = DateTime.now();
    final startOfDay = DateTime.utc(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return await RenewalActivity.db.find(
      session,
      where: (t) =>
          (t.scheduledFor >= startOfDay) &
          (t.scheduledFor < endOfDay) &
          (t.userInfoId.equals(userId)), // Dodate zagrade i ovde
    );
  }

  Future<void> toggleActivityStatus(
    Session session,
    int activityId,
    bool isCompleted,
  ) async {
    final authInfo = await session.authenticated;
    final userId = authInfo?.userId;
    if (userId == null) return;

    final activity = await RenewalActivity.db.findById(session, activityId);

    if (activity != null && activity.userInfoId == userId) {
      activity.isCompleted = isCompleted;
      await RenewalActivity.db.updateRow(session, activity);
    }
  }
}
