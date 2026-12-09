import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/features/coaches/data/data_sources/coach_remote_data_source.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_profile_entity.dart';
import 'package:live_score_app/features/coaches/domain/repos/coach_repo.dart';

class CoachRepoImpl extends CoachRepo {
  final CoachRemoteDataSource _coachRemoteDataSource;
  CoachRepoImpl(this._coachRemoteDataSource);

  @override
  Future<Either<Failure, CoachProfileEntity>> getCoachProfile({
    required int coachId,
  }) async {
    try {
      final profile = await _coachRemoteDataSource.getCoachProfile(
        coachId: coachId,
      );
      return right(profile.toEntity());
    } catch (e) {
      if (e is DioException) return left(ServerFailure.fromDio(e));

      return left(ServerFailure(e.toString()));
    }
  }
}
