import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF1E88E5); // bleu
  static const secondary = Color(0xFF43A047); // vert
  static const backgroundLight = Color(0xFFF5F5F5);
  static const backgroundDark = Color(0xFF121212);
  static const textLight = Color(0xFF000000);
  static const textDark = Color(0xFFFFFFFF);
  static const error = Color(0xFFD32F2F);
}

class AppStrings {
  static const appName = 'BelAir City';
  static const loginTitle = 'Connexion';
  static const registerTitle = 'Inscription';
  static const forgotPasswordTitle = 'Mot de passe oublié';
  static const usernameHint = 'Nom d\'utilisateur';
  static const passwordHint = 'Mot de passe';
  static const academicYearHint = 'Année universitaire';
  static const emailHint = 'Email';
  static const fullNameHint = 'Nom complet';
  static const confirmPasswordHint = 'Confirmer mot de passe';
  static const loginButton = 'Se connecter';
  static const registerButton = 'S\'inscrire';
  static const resetPasswordButton = 'Réinitialiser';
}

class AppRoles {
  static const admin = 'ADMIN';
  static const founder = 'FOUNDER';
  static const manager = 'MANAGER';
  static const president = 'PRESIDENT';
}

class AppStatuses {
  static const free = 'FREE';
  static const occupied = 'OCCUPIED';
  static const maintenance = 'MAINTENANCE';
  static const damaged = 'DAMAGED';
  static const renovated = 'RENOVATED';
}

class AppLevels {
  static const l1 = 'L1';
  static const l2 = 'L2';
  static const l3 = 'L3';
}
class AppConditions {
  static const good = 'GOOD';
  static const fair = 'FAIR';
  static const poor = 'POOR';
}