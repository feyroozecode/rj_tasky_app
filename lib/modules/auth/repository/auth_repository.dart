import 'dart:convert';
import '/../core/network/api_service.dart';
import '/../core/constants/api_constants.dart';
import '/../core/errors/failures.dart';
import '/../core/errors/exceptions.dart';
import '/../core/utils/helpers.dart';
import '../models/user_model.dart';
import '../models/auth_request.dart';

// Either class for error handling
abstract class Either<L, R> {
  const Either();
  
  T fold<T>(T Function(L) left, T Function(R) right);
}

class Left<L, R> extends Either<L, R> {
  final L value;
  const Left(this.value);
  
  @override
  T fold<T>(T Function(L) left, T Function(R) right) => left(value);
}

class Right<L, R> extends Either<L, R> {
  final R value;
  const Right(this.value);
  
  @override
  T fold<T>(T Function(L) left, T Function(R) right) => right(value);
}

class AuthRepository {
  final ApiService _apiService;
  
  AuthRepository(this._apiService);
  
  Future<Either<Failure, UserModel>> login(LoginRequest request) async {
    try {
      final response = await _apiService.post(
        ApiConstants.login,
        data: request.toJson(),
      );
      
      if (response.success) {
        final userModel = UserModel.fromJson(response.data['user'] as Map<String, dynamic>);
        final token = response.data['token'] as String;
        final refreshToken = response.data['refresh_token'] as String?;
        
        // Save auth data securely
        await SecureStorageHelper.saveUserSession(
          accessToken: token,
          userId: userModel.id,
          userData: jsonEncode(userModel.toJson()),
          refreshToken: refreshToken,
        );
        
        return Right(userModel);
      } else {
        return Left(AuthFailure(response.message ?? 'Login failed'));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure('Unexpected error: $e'));
    }
  }
  
  Future<Either<Failure, UserModel>> register(RegisterRequest request) async {
    try {
      final response = await _apiService.post(
        ApiConstants.register,
        data: request.toJson(),
      );
      
      if (response.success) {
        final userModel = UserModel.fromJson(response.data['user'] as Map<String, dynamic>);
        final token = response.data['token'] as String;
        final refreshToken = response.data['refresh_token'] as String?;
        
        // Save auth data securely
        await SecureStorageHelper.saveUserSession(
          accessToken: token,
          userId: userModel.id,
          userData: jsonEncode(userModel.toJson()),
          refreshToken: refreshToken,
        );
        
        return Right(userModel);
      } else {
        return Left(AuthFailure(response.message ?? 'Registration failed'));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure('Unexpected error: $e'));
    }
  }
  
  Future<Either<Failure, void>> logout() async {
    try {
      final token = await SecureStorageHelper.getAuthToken();
      if (token != null) {
        await _apiService.post(ApiConstants.logout);
      }
    } catch (e) {
      print('Server logout failed: $e');
    }
    
    await SecureStorageHelper.logout();
    return const Right(null);
  }
  
  Future<UserModel?> getCurrentUser() async {
    try {
      final userData = await SecureStorageHelper.getUserData();
      if (userData != null) {
        return UserModel.fromJson(jsonDecode(userData) as Map<String, dynamic>);
      }
    } catch (e) {
      print('Error parsing user data: $e');
    }
    return null;
  }
  
  Future<bool> isLoggedIn() async {
    return await SecureStorageHelper.hasValidSession();
  }
  
  Future<Either<Failure, UserModel>> refreshToken() async {
    try {
      final refreshToken = await SecureStorageHelper.getRefreshToken();
      if (refreshToken == null) {
        return const Left(AuthFailure('No refresh token available'));
      }
      
      final response = await _apiService.post(
        ApiConstants.refreshToken,
        data: {'refresh_token': refreshToken},
      );
      
      if (response.success) {
        final newToken = response.data['token'] as String;
        final newRefreshToken = response.data['refresh_token'] as String?;
        final userModel = UserModel.fromJson(response.data['user'] as Map<String, dynamic>);
        
        await SecureStorageHelper.saveAuthToken(newToken);
        if (newRefreshToken != null) {
          await SecureStorageHelper.saveRefreshToken(newRefreshToken);
        }
        
        return Right(userModel);
      } else {
        await SecureStorageHelper.logout();
        return const Left(AuthFailure('Session expired. Please login again.'));
      }
    } on ServerException catch (e) {
      await SecureStorageHelper.logout();
      return Left(ServerFailure(e.message));
    } catch (e) {
      await SecureStorageHelper.logout();
      return Left(UnknownFailure('Session refresh failed: $e'));
    }
  }
}
