// GENERATED FILE - NO editar manualmente.
// Fuente de verdad: customization.yaml
// Para actualizar estos valores, edita customization.yaml y ejecuta:
//   fvm dart run tool/customize.dart
abstract class AppConfig {
  static const String appName = 'Code conect ret pro';
  static const String orgDomain = 'com.codeconnect.rentpro';
  static const String baseUrl = 'https://codeconnect-condominos-demo.onrender.com';

  // Credenciales de licencia (Envato). Se inyectan en tiempo de build mediante
  // --dart-define para no commitear secretos. Si faltan, la validación falla
  // (fail-closed) y la app no arranca.
  static const String purchaseCode = String.fromEnvironment(
    'PURCHASE_CODE',
    defaultValue: '',
  );
  static const String envatoToken = String.fromEnvironment(
    'ENVATO_TOKEN',
    defaultValue: '',
  );
}
