import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:therenewalengine/presentation/screens/onboarding_screen.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:the_renewal_engine_client/the_renewal_engine_client.dart';
import 'package:serverpod_auth_shared_flutter/serverpod_auth_shared_flutter.dart';

late Client client;
late SessionManager sessionManager;

class AuthProvider extends ChangeNotifier {
  bool _isSignedIn = false;
  bool get isSignedIn => _isSignedIn;

  Future<void> checkAuth() async {
    _isSignedIn = await sessionManager.isSignedIn;
    notifyListeners();
  }

  void setSignedIn(bool value) {
    _isSignedIn = value;
    notifyListeners();
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  client = Client(
    'http://10.0.2.2:8080/',
    authenticationKeyManager: FlutterAuthenticationKeyManager(),
  );
  sessionManager = SessionManager(caller: client.modules.auth);
  await sessionManager.initialize();

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AuthProvider())],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Pristup auth state-u preko Provider-a
    // Možeš ovde da biraš ekran na osnovu auth statusa
    // final isSignedIn = context.watch<AuthProvider>().isSignedIn;
    return const MaterialApp(home: OnboardingScreen());
  }
}
