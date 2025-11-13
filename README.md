# App Life – Nutrition AI (LATAM)

Una aplicación móvil multiplataforma (iOS/Android) que detecta alimentos por foto y estima macros en tiempo real con precisión mejorada, privacidad fuerte y enfoque LATAM.

## 🎯 Características destacadas

- **Análisis multiángulo**: captura 2–3 vistas (cenital, 45°, lateral) + referencia (mano/moneda/plato) para mejorar precisión.
- **Base LATAM**: catálogo con platillos mexicanos, marcas locales y sinónimos regionales.
- **Modo offline inteligente**: modelo comprimido on-device + cache local cifrada.
- **Transparencia y confianza**: panel "Cómo se estimó" con intervalos de confianza y corrección guiada (human-in-the-loop).
- **Privacidad**: cifrado SQLCipher, procesamiento on-device cuando sea posible, telemetría opt-in.
- **Integraciones**: Apple Health / Health Connect (Google Fit) para pasos y entrenamientos.

## 🏗 Arquitectura

- **Flutter** (Dart) con **Riverpod** para state management.
- **Clean architecture**: Domain / Data / Presentation.
- **Freezed** + **json_serializable** para modelos inmutables.
- **Go Router** para navegación declarativa.
- **Google Fonts** (Inter) + Material Design 3.
- **SQLCipher** para base de datos encriptada local.

## ⚙️ Configuración

### Prerrequisitos

- **Flutter** SDK ≥ 3.8.1
- **Dart** 3.8+
- **Android Studio** / **Xcode** para desarrollo nativo

### Instalación

```sh
# Instalar dependencias
flutter pub get

# Generar código (Riverpod, Freezed, JSON)
dart run build_runner build --delete-conflicting-outputs

# Ejecutar en dispositivo/emulador
flutter run
```

## 🧪 Tests

```sh
# Tests unitarios y de widgets
flutter test

# Tests de integración (requiere configuración adicional)
flutter drive --target=test_driver/app.dart
```

## 🔒 Privacidad y seguridad

- Base de datos cifrada con **SQLCipher** (AES-256).
- Claves generadas con `FlutterSecureStorage` (Keychain/KeyStore).
- Telemetría opt-in, sin PII por defecto.
- Procesamiento on-device prioritario; API remota sólo si es necesario.

## 📊 Modelo de visión

El pipeline de entrenamiento se documenta en [`ai/README.md`](ai/README.md):
1. Dataset multiángulo con referencias de volumen.
2. Clasificación (MobileNet/SegFormer).
3. Cuantización para on-device (TensorFlow Lite).
4. Evaluación: accuracy ≥ 90%, MAE porción ≤ 15%, latencia < 1.2s.

## 🌐 Localización

- **Español (MX)**: idioma predeterminado.
- **Inglés (US)**: alternativa.
- Unidades métricas e imperiales configurables.

## 🚀 Próximos pasos

- [ ] Integrar modelo TFLite real y heurísticas de volumen.
- [ ] Implementar búsqueda semántica de historial.
- [ ] Sincronización opcional con backend (FastAPI).
- [ ] Paywall no intrusivo (Free / Pro).
- [ ] Legal: política de privacidad, disclaimers de salud, consentimientos.

## 📄 Licencia

Proyecto de desarrollo privado. Todos los derechos reservados.
