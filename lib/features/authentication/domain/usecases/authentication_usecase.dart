import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/authentication_entity.dart';
import '../repositories/authentication_repository.dart';

class AuthenticationUseCase {
  final AuthenticationRepository repository;

  AuthenticationUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<AuthenticationEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
