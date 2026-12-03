import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/profile_entity.dart';
import '../repositories/profile_repository.dart';

class ProfileUseCase {
  final ProfileRepository repository;

  ProfileUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<ProfileEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
