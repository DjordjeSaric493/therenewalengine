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

abstract class SphereLog implements _i1.SerializableModel {
  SphereLog._({
    this.id,
    required this.userId,
    required this.timestamp,
    required this.physical,
    required this.mental,
    required this.spiritual,
    required this.social,
  });

  factory SphereLog({
    int? id,
    required int userId,
    required DateTime timestamp,
    required double physical,
    required double mental,
    required double spiritual,
    required double social,
  }) = _SphereLogImpl;

  factory SphereLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return SphereLog(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      timestamp: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      physical: (jsonSerialization['physical'] as num).toDouble(),
      mental: (jsonSerialization['mental'] as num).toDouble(),
      spiritual: (jsonSerialization['spiritual'] as num).toDouble(),
      social: (jsonSerialization['social'] as num).toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  DateTime timestamp;

  double physical;

  double mental;

  double spiritual;

  double social;

  /// Returns a shallow copy of this [SphereLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SphereLog copyWith({
    int? id,
    int? userId,
    DateTime? timestamp,
    double? physical,
    double? mental,
    double? spiritual,
    double? social,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SphereLog',
      if (id != null) 'id': id,
      'userId': userId,
      'timestamp': timestamp.toJson(),
      'physical': physical,
      'mental': mental,
      'spiritual': spiritual,
      'social': social,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SphereLogImpl extends SphereLog {
  _SphereLogImpl({
    int? id,
    required int userId,
    required DateTime timestamp,
    required double physical,
    required double mental,
    required double spiritual,
    required double social,
  }) : super._(
         id: id,
         userId: userId,
         timestamp: timestamp,
         physical: physical,
         mental: mental,
         spiritual: spiritual,
         social: social,
       );

  /// Returns a shallow copy of this [SphereLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SphereLog copyWith({
    Object? id = _Undefined,
    int? userId,
    DateTime? timestamp,
    double? physical,
    double? mental,
    double? spiritual,
    double? social,
  }) {
    return SphereLog(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      timestamp: timestamp ?? this.timestamp,
      physical: physical ?? this.physical,
      mental: mental ?? this.mental,
      spiritual: spiritual ?? this.spiritual,
      social: social ?? this.social,
    );
  }
}
