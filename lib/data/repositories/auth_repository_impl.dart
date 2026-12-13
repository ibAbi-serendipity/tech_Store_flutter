import '../../core/constants.dart';
import '../datasources/api_service.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiService _api;
  AuthRepositoryImpl(this._api);

  @override
  Future<bool> login(String username, String password) async {
    final response = await _api.post(
      AppConstants.loginEndpoint,
      {'username': username, 'password': password},
    );
    return response is Map && response['ok'] == true;
  }
}
