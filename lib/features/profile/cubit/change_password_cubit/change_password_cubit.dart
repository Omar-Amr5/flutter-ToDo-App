import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/user_repo.dart';
import 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(ChangePasswordInitial());

  final oldPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final repo = UserRepo();

  void changePassword() async {
    if (formKey.currentState!.validate()) {
      emit(ChangePasswordLoading());
      var result = await repo.changePassword(
        oldPassword: oldPassword.text,
        newPassword: newPassword.text,
        confirmPassword: confirmPassword.text,
      );
      result.fold(
            (error) => emit(ChangePasswordError(error)),
            (msg) => emit(ChangePasswordSuccess(msg)),
      );
    }
  }
}