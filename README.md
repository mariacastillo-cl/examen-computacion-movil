# Examen Móvil — Computación Móvil

Aplicación Flutter para gestión de **Proveedores**, **Categorías** y **Productos** con autenticación Firebase, consumiendo una API REST con autenticación básica.

## Características

- **Autenticación con Firebase**
  - Login con correo y contraseña
  - Registro de cuenta
  - Recuperación de contraseña por correo
  - Sesión persistente
- **Módulo Proveedores** — Listar, ver, crear, editar y eliminar
- **Módulo Categorías** — Listar, ver, crear, editar y eliminar
- **Módulo Productos** — Listar, ver, crear, editar y eliminar (con imagen)
- Diseño Material 3 con paleta de colores coherente
- Pull-to-refresh, validación de formularios y manejo de errores

## Estructura del proyecto

```
lib/
├── main.dart                       Entry point + inicialización Firebase
├── firebase_options.dart           ⚠️ Reemplazar con config real (ver abajo)
├── core/
│   ├── theme/app_theme.dart        Paleta y theme Material 3
│   ├── api/api_client.dart         Cliente HTTP con Basic Auth
│   └── widgets/                    Widgets reutilizables (botón, input, etc.)
├── auth/
│   ├── auth_service.dart           ChangeNotifier con FirebaseAuth
│   ├── auth_gate.dart              Router login/home según sesión
│   ├── login_screen.dart
│   ├── register_screen.dart
│   └── forgot_password_screen.dart
├── home/home_screen.dart           Pantalla principal con módulos
├── providers/                      CRUD Proveedores
├── categories/                     CRUD Categorías
└── products/                       CRUD Productos
```

## Requisitos

- Flutter 3.41+ (Dart 3.11+)
- Cuenta Firebase con Authentication habilitado (correo/contraseña)
- Emulador Android (API 23+) o iOS Simulator

## Configuración

### 1. Instalar dependencias

```bash
flutter pub get
```

### 2. Configurar Firebase

Este proyecto incluye un `lib/firebase_options.dart` **placeholder**. Debes reemplazarlo con las credenciales reales de tu proyecto Firebase:

```bash
dart pub global activate flutterfire_cli
flutterfire configure --project=<TU_PROYECTO_FIREBASE>
```

Esto genera automáticamente:
- `lib/firebase_options.dart` con tus credenciales
- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`

> Recuerda habilitar **Email/Password** en Firebase Console → Authentication → Sign-in method.

### 3. Ejecutar

```bash
flutter run
```

## API Backend

La aplicación consume la siguiente API (configurada en `lib/core/api/api_client.dart`):

- **Base URL:** `http://143.198.118.203:8100`
- **Auth:** Basic Auth (`test` / `test2023`)
- **Endpoints:**
  - `ejemplos/provider_list_rest/` — GET
  - `ejemplos/provider_add_rest/` — POST
  - `ejemplos/provider_edit_rest/` — POST
  - `ejemplos/provider_del_rest/` — POST
  - (análogo para `category_*` y `product_*`)

## Autor

Examen final — Computación Móvil
