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
import '../auth/email_idp_endpoint.dart' as _i2;
import '../auth/jwt_refresh_endpoint.dart' as _i3;
import '../endpoints/butler_endpoint.dart' as _i4;
import '../endpoints/journal_endpoint.dart' as _i5;
import '../endpoints/renewal_activity_endpoint.dart' as _i6;
import '../endpoints/sphere_log_endpoint.dart' as _i7;
import '../endpoints/userstat_endpoint.dart' as _i8;
import '../greetings/greeting_endpoint.dart' as _i9;
import 'package:the_renewal_engine_server/src/generated/user_stats.dart'
    as _i10;
import 'package:the_renewal_engine_server/src/generated/renewal_activity.dart'
    as _i11;
import 'package:the_renewal_engine_server/src/generated/sphere_log.dart'
    as _i12;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i13;
import 'package:serverpod_auth_server/serverpod_auth_server.dart' as _i14;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i15;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'emailIdp': _i2.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _i3.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'butler': _i4.ButlerEndpoint()
        ..initialize(
          server,
          'butler',
          null,
        ),
      'journal': _i5.JournalEndpoint()
        ..initialize(
          server,
          'journal',
          null,
        ),
      'renewalActivity': _i6.RenewalActivityEndpoint()
        ..initialize(
          server,
          'renewalActivity',
          null,
        ),
      'sphereLog': _i7.SphereLogEndpoint()
        ..initialize(
          server,
          'sphereLog',
          null,
        ),
      'userstat': _i8.UserstatEndpoint()
        ..initialize(
          server,
          'userstat',
          null,
        ),
      'greeting': _i9.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _i1.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint).login(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'startRegistration': _i1.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _i1.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _i1.ParameterDescription(
              name: 'accountRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _i1.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _i1.ParameterDescription(
              name: 'registrationToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _i1.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _i1.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _i1.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _i1.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _i1.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newPassword': _i1.ParameterDescription(
              name: 'newPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
      },
    );
    connectors['jwtRefresh'] = _i1.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _i1.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _i1.ParameterDescription(
              name: 'refreshToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['jwtRefresh'] as _i3.JwtRefreshEndpoint)
                  .refreshAccessToken(
                    session,
                    refreshToken: params['refreshToken'],
                  ),
        ),
      },
    );
    connectors['butler'] = _i1.EndpointConnector(
      name: 'butler',
      endpoint: endpoints['butler']!,
      methodConnectors: {
        'getButlerAdvice': _i1.MethodConnector(
          name: 'getButlerAdvice',
          params: {
            'stats': _i1.ParameterDescription(
              name: 'stats',
              type: _i1.getType<_i10.UserStats>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['butler'] as _i4.ButlerEndpoint).getButlerAdvice(
                    session,
                    params['stats'],
                  ),
        ),
        'getWeeklyInsights': _i1.MethodConnector(
          name: 'getWeeklyInsights',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['butler'] as _i4.ButlerEndpoint)
                  .getWeeklyInsights(session),
        ),
      },
    );
    connectors['journal'] = _i1.EndpointConnector(
      name: 'journal',
      endpoint: endpoints['journal']!,
      methodConnectors: {
        'saveEntry': _i1.MethodConnector(
          name: 'saveEntry',
          params: {
            'content': _i1.ParameterDescription(
              name: 'content',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['journal'] as _i5.JournalEndpoint).saveEntry(
                    session,
                    params['content'],
                  ),
        ),
        'getMyEntries': _i1.MethodConnector(
          name: 'getMyEntries',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['journal'] as _i5.JournalEndpoint)
                  .getMyEntries(session),
        ),
      },
    );
    connectors['renewalActivity'] = _i1.EndpointConnector(
      name: 'renewalActivity',
      endpoint: endpoints['renewalActivity']!,
      methodConnectors: {
        'addActivity': _i1.MethodConnector(
          name: 'addActivity',
          params: {
            'activity': _i1.ParameterDescription(
              name: 'activity',
              type: _i1.getType<_i11.RenewalActivity>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['renewalActivity'] as _i6.RenewalActivityEndpoint)
                      .addActivity(
                        session,
                        params['activity'],
                      ),
        ),
        'getTodayActivities': _i1.MethodConnector(
          name: 'getTodayActivities',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['renewalActivity'] as _i6.RenewalActivityEndpoint)
                      .getTodayActivities(session),
        ),
        'toggleActivityStatus': _i1.MethodConnector(
          name: 'toggleActivityStatus',
          params: {
            'activityId': _i1.ParameterDescription(
              name: 'activityId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'isCompleted': _i1.ParameterDescription(
              name: 'isCompleted',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['renewalActivity'] as _i6.RenewalActivityEndpoint)
                      .toggleActivityStatus(
                        session,
                        params['activityId'],
                        params['isCompleted'],
                      ),
        ),
      },
    );
    connectors['sphereLog'] = _i1.EndpointConnector(
      name: 'sphereLog',
      endpoint: endpoints['sphereLog']!,
      methodConnectors: {
        'logSpheres': _i1.MethodConnector(
          name: 'logSpheres',
          params: {
            'log': _i1.ParameterDescription(
              name: 'log',
              type: _i1.getType<_i12.SphereLog>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sphereLog'] as _i7.SphereLogEndpoint).logSpheres(
                    session,
                    params['log'],
                  ),
        ),
        'getSphereLogs': _i1.MethodConnector(
          name: 'getSphereLogs',
          params: {
            'from': _i1.ParameterDescription(
              name: 'from',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'to': _i1.ParameterDescription(
              name: 'to',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['sphereLog'] as _i7.SphereLogEndpoint)
                  .getSphereLogs(
                    session,
                    params['from'],
                    params['to'],
                  ),
        ),
        'getAggregatedStats': _i1.MethodConnector(
          name: 'getAggregatedStats',
          params: {
            'days': _i1.ParameterDescription(
              name: 'days',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['sphereLog'] as _i7.SphereLogEndpoint)
                  .getAggregatedStats(
                    session,
                    params['days'],
                  ),
        ),
      },
    );
    connectors['userstat'] = _i1.EndpointConnector(
      name: 'userstat',
      endpoint: endpoints['userstat']!,
      methodConnectors: {
        'saveStats': _i1.MethodConnector(
          name: 'saveStats',
          params: {
            'stats': _i1.ParameterDescription(
              name: 'stats',
              type: _i1.getType<_i10.UserStats>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userstat'] as _i8.UserstatEndpoint).saveStats(
                    session,
                    params['stats'],
                  ),
        ),
        'getMyStats': _i1.MethodConnector(
          name: 'getMyStats',
          params: {
            'userInfoId': _i1.ParameterDescription(
              name: 'userInfoId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userstat'] as _i8.UserstatEndpoint).getMyStats(
                    session,
                    params['userInfoId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _i1.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['greeting'] as _i9.GreetingEndpoint).hello(
                session,
                params['name'],
              ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _i13.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth'] = _i14.Endpoints()..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _i15.Endpoints()
      ..initializeEndpoints(server);
  }
}
