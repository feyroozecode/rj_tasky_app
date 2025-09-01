import '/../core/network/api_service.dart';
import '/../core/constants/api_constants.dart';
import '/../core/errors/failures.dart';
import '/../core/errors/exceptions.dart';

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

class HomeRepository {
  final ApiService _apiService;
  
  HomeRepository(this._apiService);
  
  Future<Either<Failure, Map<String, dynamic>>> getDashboardData() async {
    try {
      final response = await _apiService.get(ApiConstants.dashboard);
      
      if (response.success) {
        return Right(response.data as Map<String, dynamic>? ?? {});
      } else {
        return Left(ServerFailure(response.message ?? 'Failed to load dashboard'));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure('Unexpected error: $e'));
    }
  }
  
  Future<Either<Failure, Map<String, dynamic>>> getUserProfile() async {
    try {
      final response = await _apiService.get(ApiConstants.profile);
      
      if (response.success) {
        return Right(response.data as Map<String, dynamic>? ?? {});
      } else {
        return Left(ServerFailure(response.message ?? 'Failed to load profile'));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure('Unexpected error: $e'));
    }
  }
}
