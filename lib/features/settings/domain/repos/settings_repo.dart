import 'package:dartz/dartz.dart';
import 'package:home_space/core/errors/failures.dart';

abstract class SettingsRepo {
  Future<Either<Failures, void>> signOut();
}
