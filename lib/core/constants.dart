class AppConstants {
  // Backend Render del proyecto TechStore.
  // Para pruebas locales, reemplazar por http://10.0.2.2:5000 (emulador Android)
  // o http://localhost:5000 (Flutter Web en la misma PC).
  static const String baseUrl = 'https://tech-store-r65s.onrender.com';

  static const String loginEndpoint = '$baseUrl/api/login';
  static const String productosEndpoint = '$baseUrl/api/productos';
  static const String buscarEndpoint = '$baseUrl/api/productos/buscar';
}
