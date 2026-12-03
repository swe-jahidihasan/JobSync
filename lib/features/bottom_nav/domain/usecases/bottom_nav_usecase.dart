import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/bottom_nav_entity.dart';
import '../repositories/bottom_nav_repository.dart';

class BottomNavUseCase {
  final BottomNavRepository repository;

  BottomNavUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<BottomNavEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
