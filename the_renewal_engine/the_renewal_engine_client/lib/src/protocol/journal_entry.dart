/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class JournalEntry implements _i1.SerializableModel {
  JournalEntry._({
    this.id,
    required this.userId,
    required this.timestamp,
    required this.content,
    this.moodScore,
  });

  factory JournalEntry({
    int? id,
    required int userId,
    required DateTime timestamp,
    required String content,
    double? moodScore,
  }) = _JournalEntryImpl;

  factory JournalEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return JournalEntry(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      timestamp: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      content: jsonSerialization['content'] as String,
      moodScore: (jsonSerialization['moodScore'] as num?)?.toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  DateTime timestamp;

  String content;

  double? moodScore;

  /// Returns a shallow copy of this [JournalEntry]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  JournalEntry copyWith({
    int? id,
    int? userId,
    DateTime? timestamp,
    String? content,
    double? moodScore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JournalEntry',
      if (id != null) 'id': id,
      'userId': userId,
      'timestamp': timestamp.toJson(),
      'content': content,
      if (moodScore != null) 'moodScore': moodScore,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JournalEntryImpl extends JournalEntry {
  _JournalEntryImpl({
    int? id,
    required int userId,
    required DateTime timestamp,
    required String content,
    double? moodScore,
  }) : super._(
         id: id,
         userId: userId,
         timestamp: timestamp,
         content: content,
         moodScore: moodScore,
       );

  /// Returns a shallow copy of this [JournalEntry]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  JournalEntry copyWith({
    Object? id = _Undefined,
    int? userId,
    DateTime? timestamp,
    String? content,
    Object? moodScore = _Undefined,
  }) {
    return JournalEntry(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      timestamp: timestamp ?? this.timestamp,
      content: content ?? this.content,
      moodScore: moodScore is double? ? moodScore : this.moodScore,
    );
  }
}
