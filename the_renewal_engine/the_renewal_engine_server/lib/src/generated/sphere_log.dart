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

abstract class SphereLog
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = SphereLogTable();

  static const db = SphereLogRepository._();

  @override
  int? id;

  int userId;

  DateTime timestamp;

  double physical;

  double mental;

  double spiritual;

  double social;

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static SphereLogInclude include() {
    return SphereLogInclude._();
  }

  static SphereLogIncludeList includeList({
    _i1.WhereExpressionBuilder<SphereLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SphereLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SphereLogTable>? orderByList,
    SphereLogInclude? include,
  }) {
    return SphereLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SphereLog.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(SphereLog.t),
      include: include,
    );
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

class SphereLogUpdateTable extends _i1.UpdateTable<SphereLogTable> {
  SphereLogUpdateTable(super.table);

  _i1.ColumnValue<int, int> userId(int value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> timestamp(DateTime value) =>
      _i1.ColumnValue(
        table.timestamp,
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

  _i1.ColumnValue<double, double> spiritual(double value) => _i1.ColumnValue(
    table.spiritual,
    value,
  );

  _i1.ColumnValue<double, double> social(double value) => _i1.ColumnValue(
    table.social,
    value,
  );
}

class SphereLogTable extends _i1.Table<int?> {
  SphereLogTable({super.tableRelation}) : super(tableName: 'sphere_log') {
    updateTable = SphereLogUpdateTable(this);
    userId = _i1.ColumnInt(
      'userId',
      this,
    );
    timestamp = _i1.ColumnDateTime(
      'timestamp',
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
    spiritual = _i1.ColumnDouble(
      'spiritual',
      this,
    );
    social = _i1.ColumnDouble(
      'social',
      this,
    );
  }

  late final SphereLogUpdateTable updateTable;

  late final _i1.ColumnInt userId;

  late final _i1.ColumnDateTime timestamp;

  late final _i1.ColumnDouble physical;

  late final _i1.ColumnDouble mental;

  late final _i1.ColumnDouble spiritual;

  late final _i1.ColumnDouble social;

  @override
  List<_i1.Column> get columns => [
    id,
    userId,
    timestamp,
    physical,
    mental,
    spiritual,
    social,
  ];
}

class SphereLogInclude extends _i1.IncludeObject {
  SphereLogInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => SphereLog.t;
}

class SphereLogIncludeList extends _i1.IncludeList {
  SphereLogIncludeList._({
    _i1.WhereExpressionBuilder<SphereLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SphereLog.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => SphereLog.t;
}

class SphereLogRepository {
  const SphereLogRepository._();

  /// Returns a list of [SphereLog]s matching the given query parameters.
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
  Future<List<SphereLog>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SphereLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SphereLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SphereLogTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<SphereLog>(
      where: where?.call(SphereLog.t),
      orderBy: orderBy?.call(SphereLog.t),
      orderByList: orderByList?.call(SphereLog.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [SphereLog] matching the given query parameters.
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
  Future<SphereLog?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SphereLogTable>? where,
    int? offset,
    _i1.OrderByBuilder<SphereLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SphereLogTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<SphereLog>(
      where: where?.call(SphereLog.t),
      orderBy: orderBy?.call(SphereLog.t),
      orderByList: orderByList?.call(SphereLog.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [SphereLog] by its [id] or null if no such row exists.
  Future<SphereLog?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<SphereLog>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [SphereLog]s in the list and returns the inserted rows.
  ///
  /// The returned [SphereLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<SphereLog>> insert(
    _i1.Session session,
    List<SphereLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<SphereLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [SphereLog] and returns the inserted row.
  ///
  /// The returned [SphereLog] will have its `id` field set.
  Future<SphereLog> insertRow(
    _i1.Session session,
    SphereLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<SphereLog>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [SphereLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<SphereLog>> update(
    _i1.Session session,
    List<SphereLog> rows, {
    _i1.ColumnSelections<SphereLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<SphereLog>(
      rows,
      columns: columns?.call(SphereLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SphereLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SphereLog> updateRow(
    _i1.Session session,
    SphereLog row, {
    _i1.ColumnSelections<SphereLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<SphereLog>(
      row,
      columns: columns?.call(SphereLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SphereLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SphereLog?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<SphereLogUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<SphereLog>(
      id,
      columnValues: columnValues(SphereLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SphereLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<SphereLog>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<SphereLogUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<SphereLogTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SphereLogTable>? orderBy,
    _i1.OrderByListBuilder<SphereLogTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<SphereLog>(
      columnValues: columnValues(SphereLog.t.updateTable),
      where: where(SphereLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SphereLog.t),
      orderByList: orderByList?.call(SphereLog.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [SphereLog]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<SphereLog>> delete(
    _i1.Session session,
    List<SphereLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<SphereLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [SphereLog].
  Future<SphereLog> deleteRow(
    _i1.Session session,
    SphereLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SphereLog>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<SphereLog>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<SphereLogTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<SphereLog>(
      where: where(SphereLog.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SphereLogTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<SphereLog>(
      where: where?.call(SphereLog.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
