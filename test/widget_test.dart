import 'package:flutter_test/flutter_test.dart';
import 'package:techstore_flutter/presentation/viewmodels/login_state.dart';

void main() {
  test('LoginState valida que usuario y contraseña no estén vacíos', () {
    const empty = LoginState();
    const valid = LoginState(username: 'admin', password: 'admin123');
    expect(empty.isFormValid, isFalse);
    expect(valid.isFormValid, isTrue);
  });
}
