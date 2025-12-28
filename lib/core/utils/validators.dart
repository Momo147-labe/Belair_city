class Validators {
  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) return 'Le nom d\'utilisateur est requis';
    if (value.length < 3) return 'Le nom d\'utilisateur doit contenir au moins 3 caractères';
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Le mot de passe est requis';
    if (value.length < 6) return 'Le mot de passe doit contenir au moins 6 caractères';
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'L\'email est requis';
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) return 'Email invalide';
    return null;
  }

  static String? validateFullName(String? value) {
    if (value == null || value.isEmpty) return 'Le nom complet est requis';
    if (value.length < 3) return 'Le nom complet doit contenir au moins 3 caractères';
    return null;
  }

  static String? validateConfirmPassword(String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) return 'Veuillez confirmer le mot de passe';
    if (password != confirmPassword) return 'Les mots de passe ne correspondent pas';
    return null;
  }
}
