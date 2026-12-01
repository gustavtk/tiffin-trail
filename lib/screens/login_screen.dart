import 'package:flutter/material.dart';

import '../theme.dart';
import 'main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    // Controllers must be disposed to free their memory.
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // A validator returns an error message, or null when the value is fine.
  String? _validateUsername(String? value) {
    // trim() so that a username made of only spaces counts as empty
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your username';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    return null;
  }

  void _login() {
    // validate() runs every validator in the Form and shows the errors.
    if (!_formKey.currentState!.validate()) return;

    final username = _usernameController.text.trim();

    // pushReplacement: after logging in, Back should not show Login again.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => MainScreen(username: username)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          // scrollable so the keyboard doesn't cause an overflow
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset('assets/images/hero.png', height: 210),
                    const SizedBox(height: 24),
                    const Text(
                      'Hungry? Hop in.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.green,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Log in to start your TiffinTrail',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.grey),
                    ),
                    const SizedBox(height: 28),
                    TextFormField(
                      key: const Key('usernameField'),
                      controller: _usernameController,
                      validator: _validateUsername,
                      // re-check while typing so a fixed error disappears
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      textInputAction: TextInputAction.next,
                      autocorrect: false,
                      decoration: const InputDecoration(
                        labelText: 'Username',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      key: const Key('passwordField'),
                      controller: _passwordController,
                      validator: _validatePassword,
                      // re-check while typing so a fixed error disappears
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      obscureText: _hidePassword,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _login(),
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          tooltip: _hidePassword
                              ? 'Show password'
                              : 'Hide password',
                          icon: Icon(
                            _hidePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                          onPressed: () {
                            setState(() => _hidePassword = !_hidePassword);
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 52,
                      child: FilledButton(
                        onPressed: _login,
                        child: const Text('Log In'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // There is no real authentication, so this is only a
                    // suggestion for anyone testing the app.
                    const Text(
                      'Demo login:  Stonecircle  /  foodie123',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: AppColors.grey),
                    ),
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
