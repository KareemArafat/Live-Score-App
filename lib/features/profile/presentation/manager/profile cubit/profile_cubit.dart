import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/features/profile/domain/use%20cases/create_user_use_case.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this.createUserUseCase) : super(ProfileInitial());

  final CreateUserUseCase createUserUseCase;

  String? cubitImage;
  String? cubitName;

  void updateImage({required String image}) => cubitImage = image;
  void updateName({required String name}) => cubitName = name;

  Future<void> createUser() async {
    if (cubitImage == null || cubitName == null) return;
    emit(ProfileLoading());
    await Future.delayed(Duration(seconds: 2));
    await createUserUseCase.execute(image: cubitImage!, name: cubitName!);
    emit(ProfileSuccess());
  }
}
