/*import 'package:flutter/material.dart';
import 'package:therenewalengine/presentation/screens/onboarding_screen.dart';


void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: const OnboardingScreen());
  }
}
*/
import 'package:flutter/material.dart';
import 'package:therenewalengine/presentation/screens/onboarding_screen.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:the_renewal_engine_client/the_renewal_engine_client.dart';
import 'package:serverpod_auth_shared_flutter/serverpod_auth_shared_flutter.dart'; //Share auth SessionManager

late Client client;
late SessionManager sessionManager;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //init the client
  client = Client(
    'http://10.0.2.2:8080/',
        authenticationKeyManager: FlutterAuthenticationKeyManager(),
  ); // Android emulator
  sessionManager = SessionManager(caller: client.modules.auth); //The getter 'auth' isn't defined for the type 'Modules'.
  await sessionManager.initialize();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: OnboardingScreen());
  }
}
