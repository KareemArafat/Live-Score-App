import 'package:dartz/dartz.dart';
import 'package:live_score_app/core/errors/failure.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_profile_entity.dart';
import 'package:live_score_app/features/coaches/domain/repos/coach_repo.dart';

class GetCoachProfileUseCase {
  final CoachRepo _coachRepo;

  GetCoachProfileUseCase(this._coachRepo);

  Future<Either<Failure, CoachProfileEntity>> execute({required int coachId}) {
    return _coachRepo.getCoachProfile(coachId: coachId);
  }
}
