import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/home_entity.dart';
import '../repositories/home_repository.dart';

class HomeUseCase {
  final HomeRepository repository;

  HomeUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<HomeEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
