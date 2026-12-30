import 'package:dartz/dartz.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/settings/data/data_sources/settings_local_data_source.dart';
import 'package:home_space/features/settings/domain/repos/settings_repo.dart';

class SettingsRepoImpl implements SettingsRepo {
  SettingsRepoImpl({required this.settingsLocalDataSource});

  final SettingsLocalDataSource settingsLocalDataSource;

  @override
  Future<Either<Failures, void>> signOut() async {
    try {
      await settingsLocalDataSource.clearUserSession();
      return right(null);
    } catch (e) {
      return left(LocalFailure(errMessage: e.toString()));
    }
  }
}
