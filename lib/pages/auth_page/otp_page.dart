import 'package:finance_app/ui/notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OtpPage extends StatelessWidget {
  final String email;

  const OtpPage({super.key, required this.email});

  // Cette fonction sera appelée par le formulaire une fois l'OTP validé
  Future<void> gonext(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    // On stocke le token pour que AuthWrapper nous laisse passer à l'avenir
    await prefs.setString('user_token', 'mock_jwt_token_12345');

    if (!context.mounted) return;

    AppSnackBar.show(
      context,
      message: "Authentification réussie !",
      type: SnackBarType.success,
    );

    // On efface tout l'historique de navigation et on va à Home
    Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),
              child: Column(
                children: [
                  // --- ICONE DE SÉCURITÉ ---
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: .1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.shield_outlined,
                      size: 44,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 32),

                  const Text(
                    'Vérification',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 16,
                        height: 1.5,
                      ),
                      children: [
                        const TextSpan(text: "Nous avons envoyé un code à \n"),
                        TextSpan(
                          text: email,
                          style: TextStyle(
                            color: colors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  // --- LE FORMULAIRE (Lien vers gonext ajouté) ---
                  OtpForm(onSuccess: () => gonext(context)),

                  const SizedBox(height: 30),

                  // --- LIEN DE RENVOI ---
                  TextButton(
                    onPressed: () {
                      AppSnackBar.show(
                        context,
                        message: "Nouveau code envoyé !",
                        type: SnackBarType.alert,
                      );
                    },
                    child: Text(
                      "Je n'ai pas reçu de code",
                      style: TextStyle(
                        color: colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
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

class OtpForm extends StatefulWidget {
  final VoidCallback onSuccess;
  const OtpForm({super.key, required this.onSuccess});

  @override
  State<OtpForm> createState() => _OtpFormState();
}

class _OtpFormState extends State<OtpForm> {
  final controllers = List.generate(6, (_) => TextEditingController());
  final focusNodes = List.generate(6, (_) => FocusNode());
  bool loading = false;

  @override
  void dispose() {
    for (var c in controllers) {
      c.dispose();
    }
    for (var f in focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChanged(int i, String value) {
    if (value.length > 1) {
      // Gestion du "Coller" (Paste)
      String cleanValue = value.replaceAll(RegExp(r'[^0-9]'), '');
      for (int j = 0; j < cleanValue.length && j < 6; j++) {
        controllers[j].text = cleanValue[j];
      }
      if (cleanValue.length >= 6) _submit();
      return;
    }

    if (value.isNotEmpty && i < 5) {
      focusNodes[i + 1].requestFocus();
    }

    if (controllers.map((e) => e.text).join().length == 6) {
      _submit();
    }
  }

  Future<void> _submit() async {
    setState(() => loading = true);
    // Simulation vérification backend
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() => loading = false);

    // Si tout est OK, on appelle le callback de succès
    widget.onSuccess();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            6,
            (i) => SizedBox(
              width: 48,
              height: 56,
              child: TextField(
                controller: controllers[i],
                focusNode: focusNodes[i],
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: colors.primary,
                ),
                inputFormatters: [
                  LengthLimitingTextInputFormatter(1),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: InputDecoration(
                  counterText:
                      "", // Supprime l'espace réservé au compteur en bas
                  filled: true,
                  fillColor: Colors.white,
                  // 💡 C'est ici que ça se joue : on force le padding à zéro
                  contentPadding: EdgeInsets.zero,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey.shade400),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: colors.primary, width: 2),
                  ),
                ),
                onChanged: (v) => _onChanged(i, v),
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: loading ? null : _submit,
            style: ElevatedButton.styleFrom(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: loading
                ? const CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  )
                : const Text(
                    'Vérifier le code',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
          ),
        ),
      ],
    );
  }
}
