// =============================================================================
// ARCHIVO PLACEHOLDER - REEMPLAZAR ANTES DE EJECUTAR
// =============================================================================
//
// Este archivo debe ser generado automáticamente con FlutterFire CLI:
//
//   1) dart pub global activate flutterfire_cli
//   2) flutterfire configure --project=<TU_PROYECTO_FIREBASE>
//
// Eso generará un firebase_options.dart con las credenciales reales
// y agregará los archivos google-services.json (Android) y
// GoogleService-Info.plist (iOS) a sus respectivos directorios.
//
// Si ya tienes esos valores del proyecto Firebase de las clases 7-8,
// reemplaza los strings de abajo con las credenciales correspondientes.
// =============================================================================

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions no soporta esta plataforma.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'REEMPLAZAR_WEB_API_KEY',
    appId: 'REEMPLAZAR_WEB_APP_ID',
    messagingSenderId: 'REEMPLAZAR_SENDER_ID',
    projectId: 'REEMPLAZAR_PROJECT_ID',
    authDomain: 'REEMPLAZAR_AUTH_DOMAIN',
    storageBucket: 'REEMPLAZAR_STORAGE_BUCKET',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDrVsJIZe-xaw-S64npuMu5keDnEtU3MjQ',
    appId: '1:750209090398:android:2d31fa4ce31965136ac5cf',
    messagingSenderId: '750209090398',
    projectId: 'examen-movil-morales-castillo',
    storageBucket: 'examen-movil-morales-castillo.firebasestorage.app',
  );

static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'PEGAR_API_KEY_DESDE_FIREBASE_O_GOOGLE_SERVICES',
    appId: '1:453504206828:android:90eaac1f81697071f622c9',
    messagingSenderId: '453504206828',
    projectId: 'examen-movil-mjcastillo',
    storageBucket: 'examen-movil-mjcastillo.firebasestorage.app',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'REEMPLAZAR_MACOS_API_KEY',
    appId: 'REEMPLAZAR_MACOS_APP_ID',
    messagingSenderId: 'REEMPLAZAR_SENDER_ID',
    projectId: 'REEMPLAZAR_PROJECT_ID',
    storageBucket: 'REEMPLAZAR_STORAGE_BUCKET',
    iosBundleId: 'cl.examen.examenMovil',
  );
}