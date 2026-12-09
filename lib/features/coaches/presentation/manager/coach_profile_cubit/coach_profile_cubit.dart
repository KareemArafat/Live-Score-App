import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_profile_entity.dart';
import 'package:live_score_app/features/coaches/domain/use_cases/get_coach_profile_use_case.dart';
part 'coach_profile_state.dart';

class CoachProfileCubit extends Cubit<CoachProfileState> {
  CoachProfileCubit(this.getCoachProfileUseCase)
    : super(CoachProfileInitial());

  final GetCoachProfileUseCase getCoachProfileUseCase;

  void getCoachProfile({required int coachId}) async {
    emit(CoachProfileLoading());
    var result = await getCoachProfileUseCase.execute(coachId: coachId);
    if (isClosed) return;

    result.fold(
      (l) => emit(CoachProfileFailure(errorMess: l.errorMessage)),
      (r) => emit(CoachProfileSuccess(profile: r)),
    );
  }
}
