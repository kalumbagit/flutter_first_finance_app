import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'widgets/auth_button.dart';
import 'package:finance_app/ui/notifications.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailCtrl = TextEditingController();
  final _newPassCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();

  // Changement à 6 contrôleurs et focus nodes
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _otpFocusNodes = List.generate(6, (_) => FocusNode());

  final _formKey = GlobalKey<FormState>();

  int _currentStep = 0; // 0: Email, 1: OTP (6 digits), 2: Nouveau passe
  bool _loading = false;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _newPassCtrl.dispose();
    _confirmPassCtrl.dispose();
    for (var c in _otpControllers) {
      c.dispose();
    }
    for (var f in _otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  // --- LOGIQUE DE NAVIGATION ---

  void _nextStep() {
    setState(() => _currentStep++);
  }

  Future<void> _handleAction() async {
    // Pour l'OTP, on vérifie manuellement s'il est complet
    if (_currentStep == 1) {
      String otp = _otpControllers.map((e) => e.text).join();
      if (otp.length < 6) {
        AppSnackBar.show(
          context,
          message: 'Veuillez entrer le code complet',
          type: SnackBarType.alert,
        );
        return;
      }
    } else if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1)); // Simulation backend
    setState(() => _loading = false);

    if (_currentStep == 2) {
      if (!mounted) return;
      AppSnackBar.show(
        context,
        message: 'Mot de passe mis à jour !',
        type: SnackBarType.success,
      );
      Navigator.pop(context);
    } else {
      _nextStep();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface.withValues(alpha: 0.5),
      appBar: AppBar(
        backgroundColor: colors.onSurface.withValues(alpha: 0),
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
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Column(
              children: [
                _buildHeader(colors),
                const SizedBox(height: 32),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: colors.onSurface.withValues(alpha: 0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        if (_currentStep == 0)
                          _buildEmailStep()
                        else if (_currentStep == 1)
                          _buildOtpStep(colors)
                        else
                          _buildPasswordStep(),

                        const SizedBox(height: 30),

                        AuthButton(
                          label: _currentStep == 2 ? 'Confirmer' : 'Suivant',
                          loading: _loading,
                          onPressed: _handleAction,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- SECTIONS DE FORMULAIRE ---

  Widget _buildEmailStep() {
    return _buildTextField(
      controller: _emailCtrl,
      label: 'Email de récupération',
      icon: Icons.alternate_email_rounded,
      keyboardType: TextInputType.emailAddress,
    );
  }

  Widget _buildOtpStep(ColorScheme colors) {
    return Column(
      children: [
        Text(
          "Code envoyé à ${_emailCtrl.text}",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween, // Répartition équilibrée
          children: List.generate(
            6,
            (index) => SizedBox(
              width: 40, // Taille adaptée pour 6 cases
              child: TextFormField(
                controller: _otpControllers[index],
                focusNode: _otpFocusNodes[index],
                autofocus: index == 0,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                maxLength: 1,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: colors.primary,
                ),
                decoration: InputDecoration(
                  counterText: "",
                  filled: true,
                  fillColor: Colors.grey[80],
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey[400]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: colors.primary, width: 2),
                  ),
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (value) {
                  if (value.isNotEmpty && index < 5) {
                    _otpFocusNodes[index + 1].requestFocus();
                  } else if (value.isEmpty && index > 0) {
                    _otpFocusNodes[index - 1].requestFocus();
                  }
                  // Optionnel: Validation automatique quand le 6ème est rempli
                  if (index == 5 && value.isNotEmpty) _handleAction();
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordStep() {
    return Column(
      children: [
        _buildPasswordField(
          controller: _newPassCtrl,
          label: 'Nouveau mot de passe',
          obscure: _obscureNew,
          onToggle: () => setState(() => _obscureNew = !_obscureNew),
        ),
        const SizedBox(height: 16),
        _buildPasswordField(
          controller: _confirmPassCtrl,
          label: 'Confirmer le mot de passe',
          obscure: _obscureConfirm,
          onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
          validator: (v) => v != _newPassCtrl.text
              ? 'Les mots de passe ne correspondent pas'
              : null,
        ),
      ],
    );
  }

  // --- HELPERS UI ---

  Widget _buildHeader(ColorScheme colors) {
    IconData iconData;
    if (_currentStep == 0) {
      iconData = Icons.mail_outline_rounded;
    } else if (_currentStep == 1) {
      iconData = Icons.security_rounded;
    } else {
      iconData = Icons.vpn_key_outlined;
    }

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: colors.primary.withValues(alpha: 0.08),
            shape: BoxShape.circle,
          ),
          child: Icon(iconData, size: 40, color: colors.primary),
        ),
        const SizedBox(height: 20),
        Text(
          _currentStep == 1 ? "Vérification" : "Réinitialisation",
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20),
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[200]!),
        ),
      ),
      validator: (v) => (v == null || v.isEmpty) ? 'Champ obligatoire' : null,
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required bool obscure,
    required VoidCallback onToggle,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.lock_open_rounded, size: 20),
        filled: true,
        fillColor: Colors.grey[50],
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            size: 20,
          ),
          onPressed: onToggle,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[200]!),
        ),
      ),
    );
  }
}
