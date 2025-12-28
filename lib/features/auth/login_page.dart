import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/utils/constants.dart';
import '../../core/utils/validators.dart';
import '../../core/database/database_helper.dart';
import '../../providers/auth_provider.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/dropdown_academic_year.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _selectedYear;

  final _formKey = GlobalKey<FormState>();
  List<String> _years = [];

  @override
  void initState() {
    super.initState();
    _checkAcademicYears();
  }

  /// Vérifie si la base a au moins une année académique
 Future<void> _checkAcademicYears() async {
  final db = DatabaseHelper.instance;
  final yearsData = await db.getAcademicYears(); // List<Map<String, dynamic>>

  if (!mounted) return; // <-- vérifie si le widget est encore monté

  if (yearsData.isEmpty) {
    _showCreateYearModal();
  } else {
    setState(() {
      _years = yearsData.map((e) => e['name'] as String).toList();
      final activeYear = yearsData.firstWhere(
          (e) => e['is_active'] == 1,
          orElse: () => yearsData.first);
      _selectedYear = activeYear['name'] as String;
    });
  }
}

void _showCreateYearModal() {
  final yearController = TextEditingController();
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => AlertDialog(
      title: const Text('Créer une année académique'),
      content: TextFormField(
        controller: yearController,
        decoration: const InputDecoration(
          labelText: 'Année académique',
          hintText: 'Ex: 2025-2026',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () async {
            if (yearController.text.isNotEmpty) {
              await DatabaseHelper.instance
                  .insertAcademicYear(yearController.text.trim());

              final yearsData = await DatabaseHelper.instance.getAcademicYears();

              if (!mounted) return; // <-- vérifie encore

              setState(() {
                _years = yearsData.map((e) => e['name'] as String).toList();
                final activeYear = yearsData.firstWhere(
                    (e) => e['is_active'] == 1,
                    orElse: () => yearsData.first);
                _selectedYear = activeYear['name'] as String;
              });

              Navigator.of(context).pop();
            }
          },
          child: const Text('Créer'),
        ),
      ],
    ),
  );
}



  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppStrings.loginTitle,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),
                    CustomTextField(
                      controller: _usernameController,
                      hintText: AppStrings.usernameHint,
                      validator: Validators.validateUsername,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _passwordController,
                      hintText: AppStrings.passwordHint,
                      obscureText: true,
                      validator: Validators.validatePassword,
                    ),
                    const SizedBox(height: 16),
                    DropdownAcademicYear(
                      years: _years,
                      selectedYear: _selectedYear ?? '',
                      onChanged: (value) {
                        if (value != null) setState(() => _selectedYear = value);
                      },
                    ),
                    const SizedBox(height: 24),
                  CustomButton(
  text: AppStrings.loginButton,
  onPressed: () async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedYear == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez choisir une année académique')),
      );
      return;
    }

    final success = await authProvider.login(
      _usernameController.text.trim(),
      _passwordController.text.trim(),
      _years.indexOf(_selectedYear!) + 1,
      _selectedYear!,
    );

    if (!mounted) return;

    if (success) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Nom d\'utilisateur ou mot de passe incorrect.\n'
            'Utilisateurs de test:\n'
            '• admin / admin123\n'
            '• manager / manager123'
          ),
          duration: const Duration(seconds: 5),
        ),
      );
    }
  },
),

                    const SizedBox(height: 12),
                    // Bouton de développement pour réinitialiser la DB
                    TextButton(
                      onPressed: () async {
                        await DatabaseHelper.instance.resetDatabase();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Base de données réinitialisée')),
                        );
                        // Recharger les années
                        _checkAcademicYears();
                      },
                      child: const Text('Réinitialiser DB (dev)', style: TextStyle(fontSize: 12)),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/forgot_password');
                          },
                          child: const Text(AppStrings.forgotPasswordTitle),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/register');
                          },
                          child: const Text(AppStrings.registerTitle),
                        ),
                      ],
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
