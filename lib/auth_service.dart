import 'package:local_auth/local_auth.dart';
import 'package:logger/logger.dart';

class AuthService {
  final LocalAuthentication _localAuth = LocalAuthentication();
  final Logger _logger = Logger();

  Future<bool> authenticateWithBiometrics() async {
    bool isAuthenticated = false;
    try {
      isAuthenticated = await _localAuth.authenticate(
        localizedReason: 'Please authenticate to access this feature',
        options: const AuthenticationOptions(
          useErrorDialogs: true,
          stickyAuth: true,
        ),
      );
    } catch (e) {
      _logger.e('Erro na autenticação biométrica', error: e);
    }
    return isAuthenticated;
  }
}