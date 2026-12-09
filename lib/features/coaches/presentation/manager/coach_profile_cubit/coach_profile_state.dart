part of 'coach_profile_cubit.dart';

sealed class CoachProfileState extends Equatable {
  const CoachProfileState();

  @override
  List<Object> get props => [];
}

final class CoachProfileInitial extends CoachProfileState {}

final class CoachProfileLoading extends CoachProfileState {}

final class CoachProfileSuccess extends CoachProfileState {
  final CoachProfileEntity profile;
  const CoachProfileSuccess({required this.profile});

  @override
  List<Object> get props => [profile];
}

final class CoachProfileFailure extends CoachProfileState {
  final String errorMess;
  const CoachProfileFailure({required this.errorMess});

  @override
  List<Object> get props => [errorMess];
}
