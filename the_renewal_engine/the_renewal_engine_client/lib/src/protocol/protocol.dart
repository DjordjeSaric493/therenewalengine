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
import 'greetings/greeting.dart' as _i2;
import 'journal_entry.dart' as _i3;
import 'renewal_activity.dart' as _i4;
import 'sphere_log.dart' as _i5;
import 'user_stats.dart' as _i6;
import 'package:the_renewal_engine_client/src/protocol/journal_entry.dart'
    as _i7;
import 'package:the_renewal_engine_client/src/protocol/renewal_activity.dart'
    as _i8;
import 'package:the_renewal_engine_client/src/protocol/sphere_log.dart' as _i9;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i10;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i11;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i12;
export 'greetings/greeting.dart';
export 'journal_entry.dart';
export 'renewal_activity.dart';
export 'sphere_log.dart';
export 'user_stats.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.Greeting) {
      return _i2.Greeting.fromJson(data) as T;
    }
    if (t == _i3.JournalEntry) {
      return _i3.JournalEntry.fromJson(data) as T;
    }
    if (t == _i4.RenewalActivity) {
      return _i4.RenewalActivity.fromJson(data) as T;
    }
    if (t == _i5.SphereLog) {
      return _i5.SphereLog.fromJson(data) as T;
    }
    if (t == _i6.UserStats) {
      return _i6.UserStats.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Greeting?>()) {
      return (data != null ? _i2.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.JournalEntry?>()) {
      return (data != null ? _i3.JournalEntry.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.RenewalActivity?>()) {
      return (data != null ? _i4.RenewalActivity.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.SphereLog?>()) {
      return (data != null ? _i5.SphereLog.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.UserStats?>()) {
      return (data != null ? _i6.UserStats.fromJson(data) : null) as T;
    }
    if (t == List<_i7.JournalEntry>) {
      return (data as List)
              .map((e) => deserialize<_i7.JournalEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_i8.RenewalActivity>) {
      return (data as List)
              .map((e) => deserialize<_i8.RenewalActivity>(e))
              .toList()
          as T;
    }
    if (t == List<_i9.SphereLog>) {
      return (data as List).map((e) => deserialize<_i9.SphereLog>(e)).toList()
          as T;
    }
    try {
      return _i10.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i11.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i12.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.Greeting => 'Greeting',
      _i3.JournalEntry => 'JournalEntry',
      _i4.RenewalActivity => 'RenewalActivity',
      _i5.SphereLog => 'SphereLog',
      _i6.UserStats => 'UserStats',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'the_renewal_engine.',
        '',
      );
    }

    switch (data) {
      case _i2.Greeting():
        return 'Greeting';
      case _i3.JournalEntry():
        return 'JournalEntry';
      case _i4.RenewalActivity():
        return 'RenewalActivity';
      case _i5.SphereLog():
        return 'SphereLog';
      case _i6.UserStats():
        return 'UserStats';
    }
    className = _i10.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i11.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth.$className';
    }
    className = _i12.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i2.Greeting>(data['data']);
    }
    if (dataClassName == 'JournalEntry') {
      return deserialize<_i3.JournalEntry>(data['data']);
    }
    if (dataClassName == 'RenewalActivity') {
      return deserialize<_i4.RenewalActivity>(data['data']);
    }
    if (dataClassName == 'SphereLog') {
      return deserialize<_i5.SphereLog>(data['data']);
    }
    if (dataClassName == 'UserStats') {
      return deserialize<_i6.UserStats>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i10.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth.')) {
      data['className'] = dataClassName.substring(15);
      return _i11.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i12.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }
}
