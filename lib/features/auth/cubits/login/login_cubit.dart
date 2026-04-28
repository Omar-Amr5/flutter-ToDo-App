import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/user_model.dart';
import '../../data/repo/auth_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());

  static LoginCubit get(context) => BlocProvider.of(context);

  // Controllers
  final username = TextEditingController();
  final password = TextEditingController();

  // Form key
  final formKey = GlobalKey<FormState>();

  // optional image
  String? imagePath;

  // password visibility
  bool passwordSecure = true;

  void changePasswordSecure() {
    passwordSecure = !passwordSecure;
    emit(LoginPasswordChangedVisibilityState());
  }

  Future<void> onLoginPressed() async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    emit(LoginLoadingState());

    try {
      final repo = AuthRepo();

      final result = await repo.login(
        username: username.text.trim(),
        password: password.text.trim(),
        imagePath: imagePath,
      );

      result.fold(
            (error) {
          emit(LoginErrorState(error));
        },
            (UserModel user) {
          emit(LoginSuccessState(user));
        },
      );
    } catch (e) {
      emit(LoginErrorState("Unexpected error: ${e.toString()}"));
    }
  }

  @override
  Future<void> close() {
    username.dispose();
    password.dispose();
    return super.close();
  }
}