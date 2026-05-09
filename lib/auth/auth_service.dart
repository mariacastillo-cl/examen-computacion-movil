import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthService extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<User?> signIn({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    notifyListeners();
    return cred.user;
  }

  Future<User?> register({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    notifyListeners();
    return cred.user;
  }

  Future<void> sendPasswordReset(String email) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  Future<void> signOut() async {
    await _auth.signOut();
    notifyListeners();
  }

  String parseError(Object error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
          return 'No existe una cuenta con ese correo';
        case 'wrong-password':
        case 'invalid-credential':
          return 'Credenciales inválidas';
        case 'invalid-email':
          return 'Correo electrónico no válido';
        case 'email-already-in-use':
          return 'Este correo ya está registrado';
        case 'weak-password':
          return 'La contraseña debe tener al menos 6 caracteres';
        case 'too-many-requests':
          return 'Demasiados intentos. Intenta más tarde';
        case 'network-request-failed':
          return 'Sin conexión a internet';
        default:
          return error.message ?? 'Error de autenticación';
      }
    }
    return 'Error inesperado: $error';
  }
}
