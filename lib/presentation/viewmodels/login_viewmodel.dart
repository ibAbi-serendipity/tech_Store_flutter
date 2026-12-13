import 'package:flutter/foundation.dart';
import '../../domain/repositories/auth_repository.dart';
import 'login_state.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;
  LoginState _state = const LoginState();
  LoginState get state => _state;

  LoginViewModel(this._authRepository);

  void setUsername(String value) {
    _state = _state.copyWith(
      username: value,
      status: _state.status == LoginStatus.failure ||
              _state.status == LoginStatus.error
          ? LoginStatus.idle
          : _state.status,
      errorMessage: '',
    );
    notifyListeners();
  }

  void setPassword(String value) {
    _state = _state.copyWith(
      password: value,
      status: _state.status == LoginStatus.failure ||
              _state.status == LoginStatus.error
          ? LoginStatus.idle
          : _state.status,
      errorMessage: '',
    );
    notifyListeners();
  }

  Future<void> login() async {
    if (!_state.isFormValid) {
      _state = _state.copyWith(
        status: LoginStatus.failure,
        errorMessage: 'Ingrese usuario y contraseña.',
      );
      notifyListeners();
      return;
    }

    _state = _state.copyWith(status: LoginStatus.loading, errorMessage: '');
    notifyListeners();

    try {
      final ok = await _authRepository.login(
        _state.username.trim(),
        _state.password,
      );
      _state = ok
          ? _state.copyWith(status: LoginStatus.success, errorMessage: '')
          : _state.copyWith(
              status: LoginStatus.failure,
              errorMessage: 'Credenciales incorrectas.',
            );
    } catch (error) {
      final message = error.toString();
      _state = _state.copyWith(
        status: LoginStatus.error,
        errorMessage: message.contains('SocketException') ||
                message.contains('TimeoutException')
            ? 'Error de conexión. Verifique el servidor.'
            : message.replaceFirst('Exception: ', ''),
      );
    }
    notifyListeners();
  }

  void reset() {
    _state = const LoginState();
    notifyListeners();
  }
}
