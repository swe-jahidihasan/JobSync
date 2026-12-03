import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/bottom_nav_entity.dart';
import '../../domain/repositories/bottom_nav_repository.dart';
import '../data_sources/bottom_nav_data_source.dart';

class BottomNavRepositoryImplement implements BottomNavRepository {
  final BottomNavDataSource dataSource;

  BottomNavRepositoryImplement({required this.dataSource});

  // TODO: Implement Repository methods
  // @override
  // Future<Either<Failure, List<BottomNavEntity>>> getUsers() async {
  //   try {
  //     final result = await dataSource.getUsers();
  //     return right(result);
  //   } on DioException catch (e) {
  //     return left(ServerFailure(e.message ?? 'Server error'));
  //   } catch (e) {
  //     return left(ServerFailure('Unexpected error: ${e.toString()}'));
  //   }
  // }
}
