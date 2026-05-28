import 'package:dartz/dartz.dart';
import '../../core/utils/failure.dart';

abstract class BaseRepositoryInterface<T> {
  Future<Either<Failure, T>> getById(String id);
  Future<Either<Failure, List<T>>> getAll({int page = 1, int limit = 20});
  Future<Either<Failure, T>> create(T entity);
  Future<Either<Failure, T>> update(T entity);
  Future<Either<Failure, bool>> delete(String id);
}
