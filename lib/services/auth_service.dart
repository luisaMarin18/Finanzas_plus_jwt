import 'dart:convert';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import '../config.dart';

class AuthService {
  Future<Map<String, dynamic>> login(
    String username,
    String password, {
    required String usernameOrEmail,
  }) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/auth/login');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"username": username, "password": password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          "success": true,
          "token": data["access_token"] ?? "",
          "message": "Inicio de sesión exitoso",
        };
      } else {
        final error = jsonDecode(response.body);
        return {
          "success": false,
          "message": error["message"] ?? "Error en las credenciales",
        };
      }
    } catch (e) {
      return {"success": false, "message": "Error de conexión: $e"};
    }
  }

  Future<void> logout() async {}

  Future fetchProtected(String s) async {}

  Future<bool> hasValidToken() async {
    // Aquí más adelante implementarás la validación real del token
    return false;
  }

  // ✅ Mover aquí el método getUsernameFromToken
  Future<String?> getUsernameFromToken() async {
    final token = await getAccessToken();
    if (token == null) return null;

    final parts = token.split('.');
    if (parts.length != 3) return null;

    final payload = parts[1];
    final normalized = base64Url.normalize(payload);
    final decoded = utf8.decode(base64Url.decode(normalized));
    final payloadMap = jsonDecode(decoded);

    return payloadMap['sub'];
  }
}

// ✅ Fuera de la clase puede quedar el helper para obtener el token
Future<String?> getAccessToken() async {
  // Aquí deberías implementar la lógica para obtener el token almacenado
  // Por ejemplo, usando SharedPreferences o cualquier otro método de almacenamiento
  return null; // Retorna null si no hay token
}
