import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/location_entity.dart';
import '../repositories/location_repository.dart';

class LocationUseCase {
  final LocationRepository repository;

  LocationUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<LocationEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
