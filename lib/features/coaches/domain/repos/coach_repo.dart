import 'package:dartz/dartz.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_profile_entity.dart';

abstract class CoachRepo {
  Future<Either<Failure, CoachProfileEntity>> getCoachProfile({
    required int coachId,
  });
}
