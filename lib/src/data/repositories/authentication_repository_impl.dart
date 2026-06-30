import '../../core/base/failure.dart';
import '../../core/base/result.dart';
import '../../domain/entities/login_entity.dart';
import '../../domain/entities/sign_up_entity.dart';
import '../../domain/repositories/authentication_repository.dart';
import '../services/cache/cache_service.dart';

final class AuthenticationRepositoryImpl extends AuthenticationRepository {
  AuthenticationRepositoryImpl({required this.local});

  final CacheService local;

  static const _mockSrId = 'sr001';
  static const _mockPassword = 'password';

  @override
  Future<SignUpResponseEntity> register(SignUpRequestEntity data) async {
    // TODO: implement resetPassword
    throw UnimplementedError();
  }

  @override
  Future<Result<LoginResponseEntity, Failure>> login(
    LoginRequestEntity data,
  ) async {
    // Mock auth — no network calls until the sync architecture is wired.
    await Future<void>.delayed(const Duration(milliseconds: 600));

    final srId = data.username.trim();
    final password = data.password;

    if (srId.isEmpty || password.isEmpty) {
      return const Error(
        Failure(
          type: FailureType.validation,
          message: 'SR ID and password are required',
        ),
      );
    }

    if (srId == _mockSrId && password == _mockPassword) {
      await local.save(CacheKey.isLoggedIn, true);
      if (data.shouldRemeber ?? false) {
        await local.save(CacheKey.rememberMe, true);
      }

      return Success(
        data: LoginResponseEntity(accessToken: 'mock_access_token'),
      );
    }

    return const Error(
      Failure(
        type: FailureType.unauthorized,
        message: 'Invalid SR ID or password',
      ),
    );
  }

  /// Manages the "Remember Me" functionality.
  ///
  /// When [rememberMe] is null, retrieves the current setting from cache.
  /// When [rememberMe] has a value, updates the setting in cache.
  /// Returns the current or newly saved value, defaulting to false on errors.
  @override
  Future<bool> rememberMe({bool? rememberMe}) async {
    try {
      if (rememberMe == null) {
        return local.get<bool>(CacheKey.rememberMe) ?? false;
      }

      await local.save(CacheKey.rememberMe, rememberMe);

      return rememberMe;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<String> forgotPassword(Map<String, dynamic> data) {
    // TODO: implement forgotPassword
    throw UnimplementedError();
  }

  @override
  Future<String> resetPassword(Map<String, dynamic> data) {
    // TODO: implement resetPassword
    throw UnimplementedError();
  }

  @override
  Future<String> verifyOTP(Map<String, dynamic> data) {
    // TODO: implement verifyOTP
    throw UnimplementedError();
  }

  @override
  Future<String> resendOTP(Map<String, dynamic> data) {
    // TODO: implement resendOTP
    throw UnimplementedError();
  }

  @override
  Future<void> logout() async {
    await local.remove([CacheKey.isLoggedIn, CacheKey.rememberMe]);
  }
}
