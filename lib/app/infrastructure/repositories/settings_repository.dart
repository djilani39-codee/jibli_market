import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:market/app/infrastructure/data_sources/remote_data_source/settings_remote_datasource.dart';

import '../../../core/error/exceptions.dart';
import '../../../models/failure.dart';
import '../../../models/settings.dart';


// @lazySingleton
class SettingsRepository {
  final SettingsRemoteDataSource _settingsRemoteDataSource;

  SettingsRepository(this._settingsRemoteDataSource);

  Future<Either<Failure, Settings>> getSettings() async {
    try {
      final settings = await _settingsRemoteDataSource.getSettings();
      return Right(settings);
    } on ServerException {
      return Left(ServerFailure(''));
    }
  }
}
