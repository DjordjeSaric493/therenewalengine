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

abstract class UserStats implements _i1.SerializableModel {
  UserStats._({
    this.id,
    required this.userInfoId,
    required this.spiritual,
    required this.physical,
    required this.mental,
    required this.social,
    this.lastNote,
    required this.lastUpdated,
  });

  factory UserStats({
    int? id,
    required int userInfoId,
    required double spiritual,
    required double physical,
    required double mental,
    required double social,
    String? lastNote,
    required DateTime lastUpdated,
  }) = _UserStatsImpl;

  factory UserStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserStats(
      id: jsonSerialization['id'] as int?,
      userInfoId: jsonSerialization['userInfoId'] as int,
      spiritual: (jsonSerialization['spiritual'] as num).toDouble(),
      physical: (jsonSerialization['physical'] as num).toDouble(),
      mental: (jsonSerialization['mental'] as num).toDouble(),
      social: (jsonSerialization['social'] as num).toDouble(),
      lastNote: jsonSerialization['lastNote'] as String?,
      lastUpdated: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['lastUpdated'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userInfoId;

  double spiritual;

  double physical;

  double mental;

  double social;

  String? lastNote;

  DateTime lastUpdated;

  /// Returns a shallow copy of this [UserStats]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UserStats copyWith({
    int? id,
    int? userInfoId,
    double? spiritual,
    double? physical,
    double? mental,
    double? social,
    String? lastNote,
    DateTime? lastUpdated,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserStats',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'spiritual': spiritual,
      'physical': physical,
      'mental': mental,
      'social': social,
      if (lastNote != null) 'lastNote': lastNote,
      'lastUpdated': lastUpdated.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserStatsImpl extends UserStats {
  _UserStatsImpl({
    int? id,
    required int userInfoId,
    required double spiritual,
    required double physical,
    required double mental,
    required double social,
    String? lastNote,
    required DateTime lastUpdated,
  }) : super._(
         id: id,
         userInfoId: userInfoId,
         spiritual: spiritual,
         physical: physical,
         mental: mental,
         social: social,
         lastNote: lastNote,
         lastUpdated: lastUpdated,
       );

  /// Returns a shallow copy of this [UserStats]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UserStats copyWith({
    Object? id = _Undefined,
    int? userInfoId,
    double? spiritual,
    double? physical,
    double? mental,
    double? social,
    Object? lastNote = _Undefined,
    DateTime? lastUpdated,
  }) {
    return UserStats(
      id: id is int? ? id : this.id,
      userInfoId: userInfoId ?? this.userInfoId,
      spiritual: spiritual ?? this.spiritual,
      physical: physical ?? this.physical,
      mental: mental ?? this.mental,
      social: social ?? this.social,
      lastNote: lastNote is String? ? lastNote : this.lastNote,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}
