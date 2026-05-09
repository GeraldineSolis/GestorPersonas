# 📱 Flutter App — Gestión de Personas

Aplicación móvil multiplataforma desarrollada en Flutter con enfoque en diseño de vistas y navegación. Permite navegar entre pantallas de login, registro, listado y perfil de personas.

---

## 🚀 Pantallas

| Pantalla | Descripción |
|---|---|
| **Login** | Autenticación con email y contraseña |
| **Menú Principal** | Drawer lateral + tarjetas de acceso rápido |
| **Registrar Persona** | Formulario con 5 campos y DatePicker |
| **Listar Personas** | ListView con datos y avatares de colores |
| **Mi Perfil** | Vista con SliverAppBar expandible |

---

## 🗂️ Estructura del Proyecto

```
lib/
├── main.dart
└── screens/
    ├── login_screen.dart
    ├── menu_screen.dart
    ├── registrar_persona_screen.dart
    ├── listar_personas_screen.dart
    └── profile_screen.dart
```

---

## ⚙️ Requisitos

- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- Android Studio / VS Code con extensión Flutter

---

## 🛠️ Instalación y ejecución

```bash
# Clonar el repositorio
git clone https://github.com/tu-usuario/tu-repositorio.git
cd tu-repositorio

# Instalar dependencias
flutter pub get

# Ejecutar la app
flutter run
```

---

## 🧭 Navegación

- **Login → Menú:** `Navigator.pushReplacement` (no permite volver atrás)
- **Menú → Vistas:** `Navigator.push` con animación de slide
- **Guardar → Menú:** `Navigator.pushAndRemoveUntil` (limpia el stack)
- **Logout → Login:** `Navigator.pushReplacement`

---

## 🎨 Diseño

- Paleta: azul navy `#1A237E` + celeste `#4A90D9`
- Material Design 3 con `useMaterial3: true`
- Animaciones de entrada en Login (`FadeTransition` + `SlideTransition`)
- `SliverAppBar` expandible en la pantalla de Perfil

---

## 📦 Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2
```

> No se requieren paquetes externos adicionales.