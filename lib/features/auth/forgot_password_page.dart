import 'package:flutter/material.dart';
import '../../core/utils/constants.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_text_field.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.forgotPasswordTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(controller: _emailController, hintText: AppStrings.emailHint),
              const SizedBox(height: 24),
              CustomButton(
                  text: AppStrings.resetPasswordButton,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Appelle service pour réinitialiser mot de passe
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Email sent')));
                    }
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
