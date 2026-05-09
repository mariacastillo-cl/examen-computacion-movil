import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth/auth_gate.dart';
import 'auth/auth_service.dart';
import 'core/theme/app_theme.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String? firebaseError;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    firebaseError = e.toString();
  }
  runApp(ExamenMovilApp(firebaseError: firebaseError));
}

class ExamenMovilApp extends StatelessWidget {
  final String? firebaseError;
  const ExamenMovilApp({super.key, this.firebaseError});

  @override
  Widget build(BuildContext context) {
    if (firebaseError != null) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: _FirebaseSetupScreen(error: firebaseError!),
      );
    }

    return ChangeNotifierProvider(
      create: (_) => AuthService(),
      builder: (context, _) {
        final authService = context.read<AuthService>();
        return MaterialApp(
          title: 'Examen Móvil',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          home: AuthGate(authService: authService),
        );
      },
    );
  }
}

class _FirebaseSetupScreen extends StatelessWidget {
  final String error;
  const _FirebaseSetupScreen({required this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuración Firebase')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.warning_amber_rounded,
                color: AppColors.warning, size: 56),
            const SizedBox(height: 16),
            const Text(
              'Falta configurar Firebase',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Para usar la autenticación, ejecuta:\n\n'
              '  dart pub global activate flutterfire_cli\n'
              '  flutterfire configure\n\n'
              'Eso generará lib/firebase_options.dart con tus credenciales.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.danger.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                error,
                style: const TextStyle(
                    fontFamily: 'monospace', fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
