import 'package:flutter/material.dart';
import 'package:serverpod_auth_email_flutter/serverpod_auth_email_flutter.dart';
import '../../main.dart'; // Ovde su tvoji 'client' i 'sessionManager'

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;
  String? _error;

  // KORISTIMO SERVERPOD EMAIL AUTH CONTROLLER
  late EmailAuthController _authController;

  @override
  void initState() {
    super.initState();
    // Inicijalizujemo kontroler koristeći auth modul iz klijenta
    _authController = EmailAuthController(client.modules.auth);
  }

  Future<void> _login() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      // POZIVAMO SERVERPODOVU FUNKCIJU ZA SIGN IN
      // Ovo automatski proverava bazu i vraća UserInfo ako su podaci tačni
      var userSettings = await _authController.signIn(
        _emailController.text.trim(),
        _passwordController.text,
      );

      if (userSettings != null) {
        //  OSVEŽAVAMO SESSION MANAGER
        // Ovo je ključno - SessionManager sada zna da smo ulogovani
        await sessionManager.initialize();

        if (mounted) {
          // 3. IDEMO NA ROOT (main.dart će nas sada pustiti na Dashboard)
          Navigator.of(context).pushReplacementNamed('/');
        }
      } else {
        setState(
          () => _error =
              'Invalid email or password. Edison doesn\'t recognize these.',
        );
      }
    } catch (e) {
      setState(() => _error = 'Error connecting to the server: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    //UI lagano
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    Text(
                      'Login',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(labelText: 'Email'),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passwordController,
                      decoration: const InputDecoration(labelText: 'Password'),
                      obscureText: true,
                    ),
                    const SizedBox(height: 24),
                    if (_error != null)
                      Text(_error!, style: const TextStyle(color: Colors.red)),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _loading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) _login();
                            },
                      child: _loading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Login'),
                    ),
                    //
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
