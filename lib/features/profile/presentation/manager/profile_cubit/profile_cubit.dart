import 'package:live_score_app/core/localization/translations.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/features/profile/domain/use_cases/create_user_use_case.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this.createUserUseCase) : super(ProfileInitial());

  final CreateUserUseCase createUserUseCase;

  String? cubitImage;
  String? cubitName;

  void updateImage({required String image}) => cubitImage = image;

  void updateName({required String name}) {
    cubitName = name;
    if (state is ProfileFailure) emit(ProfileInitial());
  }

  Future<void> createUser() async {
    final String name = (cubitName ?? '').trim().replaceAll(
      RegExp(r'\s+'),
      ' ',
    );
    if (name.isEmpty) {
      emit(ProfileFailure(errMess: t.enterName));
      return;
    }
    if (name.length <= 2) {
      emit(ProfileFailure(errMess: t.nameTooShort));
      return;
    }
    emit(ProfileLoading());
    await createUserUseCase.execute(image: cubitImage!, name: name);
    emit(ProfileSuccess());
  }
}
