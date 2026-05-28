import 'package:dartz/dartz.dart';
import '../../core/utils/failure.dart';

abstract class BaseRepository {
  Future<Either<Failure, T>> execute<T>(
    Future<T> Function() operation,
  ) async {
    try {
      final result = await operation();
      return Right(result);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  Failure _handleError(dynamic error) {
    if (error is Failure) {
      return error;
    }
    
    final message = error.toString();
    
    if (message.contains('SocketException') || 
        message.contains('Network')) {
      return const NetworkFailure(message: 'No internet connection');
    }
    
    if (message.contains('auth') || message.contains('unauthorized')) {
      return const AuthFailure(message: 'Authentication failed');
    }
    
    if (message.contains('cache') || message.contains('storage')) {
      return const CacheFailure(message: 'Cache error occurred');
    }
    
    return const UnknownFailure(message: 'An unexpected error occurred');
  }
}
