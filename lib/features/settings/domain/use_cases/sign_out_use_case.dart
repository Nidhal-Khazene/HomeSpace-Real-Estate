import 'package:dartz/dartz.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/settings/domain/repos/settings_repo.dart';
import 'package:home_space/shared/use_cases/use_case.dart';

class SignOutUseCase extends UseCase<void, NoParam> {
  SignOutUseCase({required this.settingsRepo});

  final SettingsRepo settingsRepo;

  @override
  Future<Either<Failures, void>> call([NoParam? param]) async {
    return await settingsRepo.signOut();
  }
}
