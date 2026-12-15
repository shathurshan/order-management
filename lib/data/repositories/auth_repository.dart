import 'package:order_management/data/model/auth_reponse_model.dart';
import 'package:order_management/data/service/auth_service.dart';

class AuthRepository {
  final AuthService authService;

  AuthRepository(this.authService);

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    return await authService.login(
      email: email,
      password: password,
    );
  }
}