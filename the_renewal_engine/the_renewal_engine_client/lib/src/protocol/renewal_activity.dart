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

abstract class RenewalActivity implements _i1.SerializableModel {
  RenewalActivity._({
    this.id,
    required this.userInfoId,
    required this.type,
    required this.sphere,
    required this.description,
    required this.impact,
    required this.timestamp,
    required this.isCompleted,
    this.scheduledFor,
  });

  factory RenewalActivity({
    int? id,
    required int userInfoId,
    required String type,
    required String sphere,
    required String description,
    required double impact,
    required DateTime timestamp,
    required bool isCompleted,
    DateTime? scheduledFor,
  }) = _RenewalActivityImpl;

  factory RenewalActivity.fromJson(Map<String, dynamic> jsonSerialization) {
    return RenewalActivity(
      id: jsonSerialization['id'] as int?,
      userInfoId: jsonSerialization['userInfoId'] as int,
      type: jsonSerialization['type'] as String,
      sphere: jsonSerialization['sphere'] as String,
      description: jsonSerialization['description'] as String,
      impact: (jsonSerialization['impact'] as num).toDouble(),
      timestamp: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      isCompleted: jsonSerialization['isCompleted'] as bool,
      scheduledFor: jsonSerialization['scheduledFor'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['scheduledFor'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userInfoId;

  String type;

  String sphere;

  String description;

  double impact;

  DateTime timestamp;

  bool isCompleted;

  DateTime? scheduledFor;

  /// Returns a shallow copy of this [RenewalActivity]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RenewalActivity copyWith({
    int? id,
    int? userInfoId,
    String? type,
    String? sphere,
    String? description,
    double? impact,
    DateTime? timestamp,
    bool? isCompleted,
    DateTime? scheduledFor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RenewalActivity',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'type': type,
      'sphere': sphere,
      'description': description,
      'impact': impact,
      'timestamp': timestamp.toJson(),
      'isCompleted': isCompleted,
      if (scheduledFor != null) 'scheduledFor': scheduledFor?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RenewalActivityImpl extends RenewalActivity {
  _RenewalActivityImpl({
    int? id,
    required int userInfoId,
    required String type,
    required String sphere,
    required String description,
    required double impact,
    required DateTime timestamp,
    required bool isCompleted,
    DateTime? scheduledFor,
  }) : super._(
         id: id,
         userInfoId: userInfoId,
         type: type,
         sphere: sphere,
         description: description,
         impact: impact,
         timestamp: timestamp,
         isCompleted: isCompleted,
         scheduledFor: scheduledFor,
       );

  /// Returns a shallow copy of this [RenewalActivity]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RenewalActivity copyWith({
    Object? id = _Undefined,
    int? userInfoId,
    String? type,
    String? sphere,
    String? description,
    double? impact,
    DateTime? timestamp,
    bool? isCompleted,
    Object? scheduledFor = _Undefined,
  }) {
    return RenewalActivity(
      id: id is int? ? id : this.id,
      userInfoId: userInfoId ?? this.userInfoId,
      type: type ?? this.type,
      sphere: sphere ?? this.sphere,
      description: description ?? this.description,
      impact: impact ?? this.impact,
      timestamp: timestamp ?? this.timestamp,
      isCompleted: isCompleted ?? this.isCompleted,
      scheduledFor: scheduledFor is DateTime?
          ? scheduledFor
          : this.scheduledFor,
    );
  }
}
