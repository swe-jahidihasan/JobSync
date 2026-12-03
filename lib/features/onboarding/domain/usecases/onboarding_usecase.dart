import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/onboarding_entity.dart';
import '../repositories/onboarding_repository.dart';

class OnboardingUseCase {
  final OnboardingRepository repository;

  OnboardingUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<OnboardingEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
