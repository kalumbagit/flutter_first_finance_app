import 'package:flutter/material.dart';
import 'widgets/auth_header.dart';
import 'widgets/auth_toggle.dart';
import 'widgets/auth_form.dart';
import 'otp_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool _isLogin = true;

  void _toggleMode(bool isLogin) => setState(() => _isLogin = isLogin);

  Future<void> _handleSubmit(Map<String, String> data) async {
    // Placeholder: remplacer par appel réel au backend / service d'auth
    final email = data['email'] ?? '';

    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    if (_isLogin) {
      // après connexion réussie, rediriger vers la page OTP
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => OtpPage(email: email)));
      return;
    }
    // création de compte: simple notification (à remplacer)
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Compte créé pour $email')));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.surface.withValues(alpha: 09), // Fond soft
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const AuthHeader(),
                  const SizedBox(height: 30),
                  // Conteneur blanc pour le formulaire
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        AuthModeToggle(
                          isLogin: _isLogin,
                          onChanged: _toggleMode,
                        ),
                        const SizedBox(height: 32),
                        AuthForm(isLogin: _isLogin, onSubmit: _handleSubmit),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
