import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/features/profile/cubit/update_user_name_cubit/update_user_name_state.dart';

import '../../data/repo/user_repo.dart';

class UpdateProfileCubit extends Cubit<UpdateProfileState> {
  UpdateProfileCubit() : super(UpdateProfileInitial());

  final nameController = TextEditingController();
  final repo = UserRepo();

  void updateName() async {
    emit(UpdateProfileLoading());
    var result = await repo.updateProfile(name: nameController.text);
    result.fold(
          (error) => emit(UpdateProfileError(error)),
          (msg) => emit(UpdateProfileSuccess(msg)),
    );
  }
}