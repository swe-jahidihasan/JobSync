import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/splash_entity.dart';
import '../repositories/splash_repository.dart';

class SplashUseCase {
  final SplashRepository repository;

  SplashUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<SplashEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
