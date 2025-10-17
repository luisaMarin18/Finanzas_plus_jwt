import "package:flutter_test/flutter_test.dart";
import "package:finanzas_plus_jwt/services/auth_service.dart";

void main() {
  test("AuthService token inicial es null", () async {
    final token = await getAccessToken();

    expect(token, isNull);
  });
}
