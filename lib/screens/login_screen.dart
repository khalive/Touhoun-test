import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/loading_button.dart';
import 'users_list_screen.dart';

// Écran de connexion moderne et épuré
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Contrôleurs pour les champs de texte
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Clé globale pour le formulaire
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // État de chargement
  bool _isLoading = false;

  @override
  void dispose() {
    // Nettoyage des contrôleurs
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Validation de l'email
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'L\'email est requis';
    }
    if (!value.contains('@') || !value.contains('.')) {
      return 'Email invalide';
    }
    return null;
  }

  // Validation du mot de passe
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le mot de passe est requis';
    }
    if (value.length < 6) {
      return 'Minimum 6 caractères';
    }
    return null;
  }

  // Gestion de la connexion
  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Simulation d'une connexion
      Future.delayed(const Duration(seconds: 2), () {
        setState(() => _isLoading = false);

        // Navigation vers la liste des utilisateurs
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const UsersListScreen()),
        );

        // Feedback positif
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Connexion réussie !'),
            backgroundColor: AppColors.successGreen,
            duration: Duration(seconds: 2),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, AppColors.lightGrey],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Titre
                    Text(
                      'Bienvenue',
                      style: AppTextStyles.heading,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Connectez-vous pour continuer',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.darkGrey.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: 48),

                    // Champ Email
                    CustomTextField(
                      controller: _emailController,
                      label: 'Adresse email',
                      prefixIcon: Icons.email_outlined,
                      validator: _validateEmail,
                    ),

                    // Champ Mot de passe
                    CustomTextField(
                      controller: _passwordController,
                      label: 'Mot de passe',
                      prefixIcon: Icons.lock_outline,
                      isPassword: true,
                      validator: _validatePassword,
                    ),

                    // Bouton de connexion
                    LoadingButton(
                      text: 'SE CONNECTER',
                      onPressed: _handleLogin,
                      isLoading: _isLoading,
                    ),

                    // Lien d'inscription
                    Center(
                      child: TextButton(
                        onPressed: () {
                          // Simuler l'inscription
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Fonctionnalité à venir'),
                              backgroundColor: AppColors.primaryBlue,
                            ),
                          );
                        },
                        child: const Text(
                          'Pas encore de compte ? S\'inscrire',
                          style: TextStyle(
                            color: AppColors.primaryBlue,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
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