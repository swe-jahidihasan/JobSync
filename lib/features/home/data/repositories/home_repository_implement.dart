import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/home_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../data_sources/home_data_source.dart';

class HomeRepositoryImplement implements HomeRepository {
  final HomeDataSource dataSource;

  HomeRepositoryImplement({required this.dataSource});

  // TODO: Implement Repository methods
  // @override
  // Future<Either<Failure, List<HomeEntity>>> getUsers() async {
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
