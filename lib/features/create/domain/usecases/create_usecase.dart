import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/create_entity.dart';
import '../repositories/create_repository.dart';

class CreateUseCase {
  final CreateRepository repository;

  CreateUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<CreateEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
