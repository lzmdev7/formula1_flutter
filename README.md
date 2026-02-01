# 🏎️ Formula 1 App STATUS: ON-GOING 🛠️

[![Flutter](https://img.shields.io/badge/Flutter-3.22-blue.svg)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0-blue.svg)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Una aplicación móvil moderna para seguir la Fórmula 1, construida con Flutter. Obtén información en tiempo real sobre carreras, pilotos, equipos y clasificaciones.

<p align="center">
  <img src="https://img.shields.io/badge/platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Windows-blue" alt="Plataformas">
  <img src="https://img.shields.io/github/last-commit/tu-usuario/formula1_flutter" alt="Último commit">
  <img src="https://img.shields.io/badge/API-SportMonks-orange" alt="API">
</p>

## 📱 Capturas de Pantalla

<div align="center">
  <table>
    <tr>
      <td align="center">
        <img src="screenshots/home_screen_1.png" width="200" alt="Pantalla de Inicio">
        <img src="screenshots/home_screen_2.png" width="200" alt="Pantalla de Inicio">
        <br>
        <em>Pantalla de Inicio</em>
      </td>
      <td align="center">
        <img src="screenshots/calendar.png" width="200" alt="Calendario">
        <br>
        <em>Calendario</em>
      </td>
      <td align="center">
        <img src="screenshots/standings.png" width="200" alt="Clasificación">
        <br>
        <em>Clasificación</em>
      </td>
    </tr>
  </table>
</div>

## ✨ Características

### 🏁 **Carreras**
- 📅 Calendario completo de la temporada actual
- 🏆 Próximas carreras con cuenta regresiva
- ✅ Carreras completadas con resultados
- 🌍 Información detallada de circuitos
- 📍 Ubicación y horarios de cada GP

### 🏎️ **Pilotos**
- 📊 Clasificación actual de pilotos
- 👤 Perfiles con estadísticas
- 🇺🇳 Nacionalidad y número de piloto
- 🏅 Posiciones históricas
- 📈 Evolución en la temporada

### 🏗️ **Equipos**
- 👥 Información de todos los constructores
- 🎨 Colores oficiales de cada escudería
- 📈 Puntos en el campeonato
- 🏆 Historial de victorias

### ⚙️ **Funcionalidades Avanzadas**
- 🔄 Datos en tiempo real via SportMonks API
- 📱 Diseño responsive para móvil y web
- 🌙 Tema claro y agradable a la vista
- 🔍 Búsqueda y filtros
- 💾 Datos offline de respaldo
- 🌐 Soporte múltiples temporadas (2016-presente)

## 🛠️ Tecnologías Utilizadas

- **Frontend**: Flutter 3.22, Dart 3.0
- **Estado**: 
- **API**: SportMonks Formula 1 API
- **HTTP**: Dio/Http package
- **Persistencia**: Shared Preferences/SQLite
- **UI**: Material Design 3, Custom Themes
- **Animaciones**: Flutter Animations


## 🚀 Empezando

### Prerrequisitos

- Flutter SDK >= 3.22
- Dart >= 3.0
- Android Studio / VS Code
- Dispositivo Android/iOS o emulador

### Instalación

1. **Clonar el repositorio**
```bash
   git clone https://github.com/tu-usuario/formula1_flutter.git
   cd formula1_flutter
   ```
2. **Instalar dependencias**
```bash 
flutter pub get
``` 
3. **Configurar API Key**
Obtén una API Key de SportMonks
    - Regístrate en SportMonks
    - Suscríbete al plan Free Tier (500 request/mes)
    - Obtén tu API TOKEN
Reemplaza TU_API_TOKEN en lib/services/sportmonks_service.dart

4. **Ejecutar la aplicación**
### Para Android
```
flutter run
```

### Para iOS
```
flutter run -d ios
```
### Para Web
```
flutter run -d chrome
```

### Para Windows
```
flutter run -d windows
```
