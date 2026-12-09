part of 'player_profile_cubit.dart';

sealed class PlayerProfileState extends Equatable {
  const PlayerProfileState();

  @override
  List<Object> get props => [];
}

final class PlayerProfileInitial extends PlayerProfileState {}

final class PlayerProfileLoading extends PlayerProfileState {}

final class PlayerProfileSuccess extends PlayerProfileState {
  final PlayerProfileEntity profile;
  const PlayerProfileSuccess({required this.profile});

  @override
  List<Object> get props => [profile];
}

final class PlayerProfileFailure extends PlayerProfileState {
  final String errorMess;
  const PlayerProfileFailure({required this.errorMess});

  @override
  List<Object> get props => [errorMess];
}
