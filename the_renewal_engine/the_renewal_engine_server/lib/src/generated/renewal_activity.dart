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

abstract class RenewalActivity
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = RenewalActivityTable();

  static const db = RenewalActivityRepository._();

  @override
  int? id;

  int userInfoId;

  String type;

  String sphere;

  String description;

  double impact;

  DateTime timestamp;

  bool isCompleted;

  DateTime? scheduledFor;

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static RenewalActivityInclude include() {
    return RenewalActivityInclude._();
  }

  static RenewalActivityIncludeList includeList({
    _i1.WhereExpressionBuilder<RenewalActivityTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RenewalActivityTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RenewalActivityTable>? orderByList,
    RenewalActivityInclude? include,
  }) {
    return RenewalActivityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RenewalActivity.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RenewalActivity.t),
      include: include,
    );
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

class RenewalActivityUpdateTable extends _i1.UpdateTable<RenewalActivityTable> {
  RenewalActivityUpdateTable(super.table);

  _i1.ColumnValue<int, int> userInfoId(int value) => _i1.ColumnValue(
    table.userInfoId,
    value,
  );

  _i1.ColumnValue<String, String> type(String value) => _i1.ColumnValue(
    table.type,
    value,
  );

  _i1.ColumnValue<String, String> sphere(String value) => _i1.ColumnValue(
    table.sphere,
    value,
  );

  _i1.ColumnValue<String, String> description(String value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<double, double> impact(double value) => _i1.ColumnValue(
    table.impact,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> timestamp(DateTime value) =>
      _i1.ColumnValue(
        table.timestamp,
        value,
      );

  _i1.ColumnValue<bool, bool> isCompleted(bool value) => _i1.ColumnValue(
    table.isCompleted,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> scheduledFor(DateTime? value) =>
      _i1.ColumnValue(
        table.scheduledFor,
        value,
      );
}

class RenewalActivityTable extends _i1.Table<int?> {
  RenewalActivityTable({super.tableRelation})
    : super(tableName: 'renewal_activity') {
    updateTable = RenewalActivityUpdateTable(this);
    userInfoId = _i1.ColumnInt(
      'userInfoId',
      this,
    );
    type = _i1.ColumnString(
      'type',
      this,
    );
    sphere = _i1.ColumnString(
      'sphere',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    impact = _i1.ColumnDouble(
      'impact',
      this,
    );
    timestamp = _i1.ColumnDateTime(
      'timestamp',
      this,
    );
    isCompleted = _i1.ColumnBool(
      'isCompleted',
      this,
    );
    scheduledFor = _i1.ColumnDateTime(
      'scheduledFor',
      this,
    );
  }

  late final RenewalActivityUpdateTable updateTable;

  late final _i1.ColumnInt userInfoId;

  late final _i1.ColumnString type;

  late final _i1.ColumnString sphere;

  late final _i1.ColumnString description;

  late final _i1.ColumnDouble impact;

  late final _i1.ColumnDateTime timestamp;

  late final _i1.ColumnBool isCompleted;

  late final _i1.ColumnDateTime scheduledFor;

  @override
  List<_i1.Column> get columns => [
    id,
    userInfoId,
    type,
    sphere,
    description,
    impact,
    timestamp,
    isCompleted,
    scheduledFor,
  ];
}

class RenewalActivityInclude extends _i1.IncludeObject {
  RenewalActivityInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => RenewalActivity.t;
}

class RenewalActivityIncludeList extends _i1.IncludeList {
  RenewalActivityIncludeList._({
    _i1.WhereExpressionBuilder<RenewalActivityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RenewalActivity.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => RenewalActivity.t;
}

class RenewalActivityRepository {
  const RenewalActivityRepository._();

  /// Returns a list of [RenewalActivity]s matching the given query parameters.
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
  Future<List<RenewalActivity>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RenewalActivityTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RenewalActivityTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RenewalActivityTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<RenewalActivity>(
      where: where?.call(RenewalActivity.t),
      orderBy: orderBy?.call(RenewalActivity.t),
      orderByList: orderByList?.call(RenewalActivity.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [RenewalActivity] matching the given query parameters.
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
  Future<RenewalActivity?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RenewalActivityTable>? where,
    int? offset,
    _i1.OrderByBuilder<RenewalActivityTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RenewalActivityTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<RenewalActivity>(
      where: where?.call(RenewalActivity.t),
      orderBy: orderBy?.call(RenewalActivity.t),
      orderByList: orderByList?.call(RenewalActivity.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [RenewalActivity] by its [id] or null if no such row exists.
  Future<RenewalActivity?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<RenewalActivity>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [RenewalActivity]s in the list and returns the inserted rows.
  ///
  /// The returned [RenewalActivity]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<RenewalActivity>> insert(
    _i1.Session session,
    List<RenewalActivity> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<RenewalActivity>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [RenewalActivity] and returns the inserted row.
  ///
  /// The returned [RenewalActivity] will have its `id` field set.
  Future<RenewalActivity> insertRow(
    _i1.Session session,
    RenewalActivity row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RenewalActivity>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RenewalActivity]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RenewalActivity>> update(
    _i1.Session session,
    List<RenewalActivity> rows, {
    _i1.ColumnSelections<RenewalActivityTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RenewalActivity>(
      rows,
      columns: columns?.call(RenewalActivity.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RenewalActivity]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RenewalActivity> updateRow(
    _i1.Session session,
    RenewalActivity row, {
    _i1.ColumnSelections<RenewalActivityTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RenewalActivity>(
      row,
      columns: columns?.call(RenewalActivity.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RenewalActivity] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RenewalActivity?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<RenewalActivityUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RenewalActivity>(
      id,
      columnValues: columnValues(RenewalActivity.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RenewalActivity]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RenewalActivity>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<RenewalActivityUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<RenewalActivityTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RenewalActivityTable>? orderBy,
    _i1.OrderByListBuilder<RenewalActivityTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RenewalActivity>(
      columnValues: columnValues(RenewalActivity.t.updateTable),
      where: where(RenewalActivity.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RenewalActivity.t),
      orderByList: orderByList?.call(RenewalActivity.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RenewalActivity]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RenewalActivity>> delete(
    _i1.Session session,
    List<RenewalActivity> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RenewalActivity>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RenewalActivity].
  Future<RenewalActivity> deleteRow(
    _i1.Session session,
    RenewalActivity row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RenewalActivity>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RenewalActivity>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<RenewalActivityTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RenewalActivity>(
      where: where(RenewalActivity.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RenewalActivityTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RenewalActivity>(
      where: where?.call(RenewalActivity.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
