import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _IntroSlide {
  final String title;
  final String description;
  final String imagePath;

  const _IntroSlide({
    required this.title,
    required this.description,
    required this.imagePath,
  });
}

class Intro extends StatefulWidget {
  const Intro({super.key});

  @override
  State<Intro> createState() => _IntroState();
}

class _IntroState extends State<Intro> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<_IntroSlide> _slides = const [
    _IntroSlide(
      title: 'Pourquoi nous ?',
      description:
          'Nous simplifions la gestion financière pour vous aider à mieux contrôler vos dépenses et atteindre vos objectifs.',
      imagePath: 'assets/intro/why_us.png',
    ),
    _IntroSlide(
      title: 'Qui sommes-nous ?',
      description:
          'Une équipe passionnée par la technologie et la finance, engagée à créer des outils utiles et sécurisés.',
      imagePath: 'assets/intro/who_we_are.png',
    ),
    _IntroSlide(
      title: 'Notre objectif',
      description:
          'Vous offrir une solution claire, fiable et moderne pour gérer votre argent au quotidien.',
      imagePath: 'assets/intro/goal.png',
    ),
    _IntroSlide(
      title: 'Nos avantages',
      description:
          'Suivi des dépenses, cartes bancaires, objectifs financiers et sécurité renforcée, tout en un seul endroit.',
      imagePath: 'assets/intro/advantages.png',
    ),
  ];

  Future<void> _nextPage() async {
    if (_currentIndex < _slides.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // 1. Marquer que l'utilisateur a vu l'intro
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('is_first_time', false);

      // 2. Vérifier si le widget est toujours "monté" avant de naviguer
      // (Bonne pratique pro pour éviter des erreurs si l'utilisateur quitte vite)
      if (!mounted) return;

      // 3. Rediriger vers l'authentification
      Navigator.pushReplacementNamed(context, '/auth');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: Container(
        // 🔵 Dégradé bas → haut
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [colors.primary.withValues(alpha: 0.75), colors.surface],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 🔵 Forme en U en haut
              SizedBox(height: 140),

              // Slides
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _slides.length,
                  onPageChanged: (index) {
                    setState(() => _currentIndex = index);
                  },
                  itemBuilder: (context, index) {
                    return _IntroSlideView(slide: _slides[index]);
                  },
                ),
              ),

              // Indicateurs + bouton
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),
                child: Column(
                  children: [
                    _DotsIndicator(count: _slides.length, index: _currentIndex),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _nextPage,
                        child: Text(
                          _currentIndex == _slides.length - 1
                              ? 'Commencer'
                              : 'Suivant',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IntroSlideView extends StatelessWidget {
  final _IntroSlide slide;

  const _IntroSlideView({required this.slide});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(
            image: AssetImage(slide.imagePath),
            height: 240,
            fit: BoxFit.contain,
          ), // ✅ on utilise .image pour éviter de charger plusieurs fois l'image
          const SizedBox(height: 32),
          Text(
            slide.title,
            style: textTheme.headlineMedium?.copyWith(color: Colors.white),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            slide.description,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _DotsIndicator extends StatelessWidget {
  final int count;
  final int index;

  const _DotsIndicator({required this.count, required this.index});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (i) => AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: index == i ? 16 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: index == i
                ? Theme.of(context).colorScheme.primary
                : Colors.grey.shade400,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}
