import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'pages/page_contexte/introd.dart';
import 'pages/page_home/home.dart';
import 'pages/auth_page/auth_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finance App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      // On utilise initialRoute au lieu de home pour gérer la redirection logicielle
      home: const AuthWrapper(),
      routes: {
        '/intro': (context) => const Intro(),
        '/auth': (context) => const AuthPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}

// --- LE CERVEAU DE L'APPLICATION ---
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  Future<String> _determineInitialRoute() async {
    // Initialisation du stockage local
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    // 1. Vérifier si c'est la première connexion
    // Si 'is_first_time' est null, on considère que c'est true par défaut
    final bool isFirstTime = prefs.getBool('is_first_time') ?? true;

    // 2. Vérifier le token
    // On récupère le token (String). S'il n'existe pas ou est vide, il est invalide.
    final String? token = prefs.getString('user_token');
    final bool isTokenValid = token != null && token.isNotEmpty;

    //3. Verifier le nombre de connexion pour reinitialiser la prochaine connexion
    int nbreConnect = prefs.getInt('nbre_connect') ?? 0;
    // Incrément du compteur
    nbreConnect++;
    await prefs.setInt('nbre_connect', nbreConnect);

    if (nbreConnect % 3 == 0) {
      // Forcer logout
      await prefs.remove('user_token');
    }

    if (nbreConnect % 5 == 0) {
      // Revoir onboarding occasionnellement
      await prefs.setBool('is_first_time', true);
    }

    // Petit délai pour l'effet "pro" (Splash effect)
    await Future.delayed(const Duration(milliseconds: 1000));

    if (isFirstTime) {
      return '/intro';
    }

    if (!isTokenValid) {
      return '/auth';
    }

    return '/home';
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _determineInitialRoute(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
              ),
            ),
          );
        }

        // Navigation basée sur le résultat
        final String initialRoute = snapshot.data ?? '/auth';

        // Widgets de redirection
        switch (initialRoute) {
          case '/intro':
            return const Intro();
          case '/home':
            return const HomePage();
          default:
            return const AuthPage();
        }
      },
    );
  }
}
