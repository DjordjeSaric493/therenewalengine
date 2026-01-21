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
import 'package:serverpod/serverpod.dart' as _i1;

abstract class UserStats
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = UserStatsTable();

  static const db = UserStatsRepository._();

  @override
  int? id;

  int userInfoId;

  double spiritual;

  double physical;

  double mental;

  double social;

  String? lastNote;

  DateTime lastUpdated;

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static UserStatsInclude include() {
    return UserStatsInclude._();
  }

  static UserStatsIncludeList includeList({
    _i1.WhereExpressionBuilder<UserStatsTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserStatsTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserStatsTable>? orderByList,
    UserStatsInclude? include,
  }) {
    return UserStatsIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserStats.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(UserStats.t),
      include: include,
    );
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

class UserStatsUpdateTable extends _i1.UpdateTable<UserStatsTable> {
  UserStatsUpdateTable(super.table);

  _i1.ColumnValue<int, int> userInfoId(int value) => _i1.ColumnValue(
    table.userInfoId,
    value,
  );

  _i1.ColumnValue<double, double> spiritual(double value) => _i1.ColumnValue(
    table.spiritual,
    value,
  );

  _i1.ColumnValue<double, double> physical(double value) => _i1.ColumnValue(
    table.physical,
    value,
  );

  _i1.ColumnValue<double, double> mental(double value) => _i1.ColumnValue(
    table.mental,
    value,
  );

  _i1.ColumnValue<double, double> social(double value) => _i1.ColumnValue(
    table.social,
    value,
  );

  _i1.ColumnValue<String, String> lastNote(String? value) => _i1.ColumnValue(
    table.lastNote,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> lastUpdated(DateTime value) =>
      _i1.ColumnValue(
        table.lastUpdated,
        value,
      );
}

class UserStatsTable extends _i1.Table<int?> {
  UserStatsTable({super.tableRelation}) : super(tableName: 'user_stats') {
    updateTable = UserStatsUpdateTable(this);
    userInfoId = _i1.ColumnInt(
      'userInfoId',
      this,
    );
    spiritual = _i1.ColumnDouble(
      'spiritual',
      this,
    );
    physical = _i1.ColumnDouble(
      'physical',
      this,
    );
    mental = _i1.ColumnDouble(
      'mental',
      this,
    );
    social = _i1.ColumnDouble(
      'social',
      this,
    );
    lastNote = _i1.ColumnString(
      'lastNote',
      this,
    );
    lastUpdated = _i1.ColumnDateTime(
      'lastUpdated',
      this,
    );
  }

  late final UserStatsUpdateTable updateTable;

  late final _i1.ColumnInt userInfoId;

  late final _i1.ColumnDouble spiritual;

  late final _i1.ColumnDouble physical;

  late final _i1.ColumnDouble mental;

  late final _i1.ColumnDouble social;

  late final _i1.ColumnString lastNote;

  late final _i1.ColumnDateTime lastUpdated;

  @override
  List<_i1.Column> get columns => [
    id,
    userInfoId,
    spiritual,
    physical,
    mental,
    social,
    lastNote,
    lastUpdated,
  ];
}

class UserStatsInclude extends _i1.IncludeObject {
  UserStatsInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => UserStats.t;
}

class UserStatsIncludeList extends _i1.IncludeList {
  UserStatsIncludeList._({
    _i1.WhereExpressionBuilder<UserStatsTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserStats.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => UserStats.t;
}

class UserStatsRepository {
  const UserStatsRepository._();

  /// Returns a list of [UserStats]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<UserStats>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<UserStatsTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserStatsTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserStatsTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<UserStats>(
      where: where?.call(UserStats.t),
      orderBy: orderBy?.call(UserStats.t),
      orderByList: orderByList?.call(UserStats.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [UserStats] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<UserStats?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<UserStatsTable>? where,
    int? offset,
    _i1.OrderByBuilder<UserStatsTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<UserStatsTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<UserStats>(
      where: where?.call(UserStats.t),
      orderBy: orderBy?.call(UserStats.t),
      orderByList: orderByList?.call(UserStats.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [UserStats] by its [id] or null if no such row exists.
  Future<UserStats?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<UserStats>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [UserStats]s in the list and returns the inserted rows.
  ///
  /// The returned [UserStats]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<UserStats>> insert(
    _i1.Session session,
    List<UserStats> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<UserStats>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [UserStats] and returns the inserted row.
  ///
  /// The returned [UserStats] will have its `id` field set.
  Future<UserStats> insertRow(
    _i1.Session session,
    UserStats row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserStats>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [UserStats]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<UserStats>> update(
    _i1.Session session,
    List<UserStats> rows, {
    _i1.ColumnSelections<UserStatsTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<UserStats>(
      rows,
      columns: columns?.call(UserStats.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserStats]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserStats> updateRow(
    _i1.Session session,
    UserStats row, {
    _i1.ColumnSelections<UserStatsTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserStats>(
      row,
      columns: columns?.call(UserStats.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserStats] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserStats?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<UserStatsUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<UserStats>(
      id,
      columnValues: columnValues(UserStats.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserStats]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<UserStats>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<UserStatsUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<UserStatsTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<UserStatsTable>? orderBy,
    _i1.OrderByListBuilder<UserStatsTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<UserStats>(
      columnValues: columnValues(UserStats.t.updateTable),
      where: where(UserStats.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserStats.t),
      orderByList: orderByList?.call(UserStats.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [UserStats]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<UserStats>> delete(
    _i1.Session session,
    List<UserStats> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<UserStats>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [UserStats].
  Future<UserStats> deleteRow(
    _i1.Session session,
    UserStats row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserStats>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<UserStats>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<UserStatsTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<UserStats>(
      where: where(UserStats.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<UserStatsTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<UserStats>(
      where: where?.call(UserStats.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
