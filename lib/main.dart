import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/session/session_manager.dart';
import 'providers/auth_provider.dart';
import 'providers/student_provider.dart';
import 'providers/room_provider.dart';
import 'providers/dashboard_provider.dart';
import 'shared/theme/app_theme.dart';
import 'features/auth/login_page.dart';
import 'features/auth/register_page.dart';
import 'features/auth/forgot_password_page.dart';
import 'navigation/app_routes.dart';
import 'navigation/bottom_navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Charger session existante
  final session = SessionManager();
  await session.loadSession();

  runApp(BelAirCityApp(session: session));
}

class BelAirCityApp extends StatelessWidget {
  final SessionManager session;

  const BelAirCityApp({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => StudentProvider()),
        ChangeNotifierProvider(create: (_) => RoomProvider()),
        ChangeNotifierProvider(create: (_) => DashboardProvider()),
      ],
      child: MaterialApp(
        title: 'BelAir City',
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: session.isLoggedIn ? AppRoutes.dashboard : AppRoutes.login,
        routes: {
          AppRoutes.login: (_) => const LoginPage(),
          AppRoutes.register: (_) => const RegisterPage(),
          AppRoutes.forgotPassword: (_) => const ForgotPasswordPage(),
          AppRoutes.dashboard: (_) => const BottomNavBar(),
        },
      ),
    );
  }
}
