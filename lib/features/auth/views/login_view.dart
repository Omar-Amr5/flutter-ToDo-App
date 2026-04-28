import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:todo_app/features/add_task/views/add_task_view.dart';
import 'package:todo_app/features/auth/views/register_view.dart';
import '../../../core/helper/app_navigator.dart';
import '../../../core/helper/app_popup.dart';
import '../../../core/helper/app_validator.dart';
import '../../../core/network/api_helper.dart';
import '../../../core/translation/translation_keys.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/widgets/custom_btn.dart';
import '../../../core/widgets/custom_from_field.dart';
import '../../../core/widgets/image_manager.dart';
import '../../home/cubit/get_tasks_cubit/get_tasks_cubit.dart';
import '../../home/views/home_view.dart';
import '../cubits/login/login_cubit.dart';
import '../cubits/login/login_state.dart';
import '../data/model/user_model.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: Scaffold(
        body: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginErrorState) {
              SnackBarPopUp().show(
                context: context,
                message: state.error,
                state: PopUpState.error,
              );
            }

            if (state is LoginSuccessState) {
              SnackBarPopUp().show(
                context: context,
                message:
                'Logged in successfully\nWelcome ${state.user.username}',
                state: PopUpState.success,
              );

              WidgetsBinding.instance.addPostFrameCallback((_) {
                AppNavigator.goTo(
                  context,
                  const HomeView(),
                  replaceAll: true,
                );
              });
            }
          },
          builder: (context, state) {
            final cubit = LoginCubit.get(context);

            return Form(
              key: cubit.formKey,
              child: Column(
                children: [
                  ImageManager(
                      unselectedImageBuilder:Image.asset(
                        'assets/images/flag.png',
                        height: 298.h,
                        width: 375.w,
                        fit: BoxFit.cover,
                      ),
                      onImageSelected: (path)=> cubit.imagePath = path,
                      selectedImageBuilder: (String imagePath){
                        return SizedBox(
                            height: 100,
                            width: 100,
                            child: Image.file(File(imagePath), fit: BoxFit.contain,)
                        );
                      }
                  ),
                  SizedBox(height: 20,),

                  CustomFormField(
                    controller: cubit.username,
                    hintText: "Email",
                    leftIcon: SizedBox(
                      width: 24.w,
                      height: 24.h,
                      child: SvgPicture.asset(
                        'assets/icons/Profile.svg',
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                    validator: AppValidator.validateRequired,
                  ),

                  const SizedBox(height: 10),

                  CustomFormField(
                    controller: cubit.password,
                    hintText: "Password",
                    leftIcon: SizedBox(
                      width: 24.w,
                      height: 24.h,
                      child: SvgPicture.asset(
                        'assets/icons/Password.svg',
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                    rightIcon: SizedBox(
                      width: 24.w,
                      height: 24.h,
                      child: SvgPicture.asset(
                        'assets/icons/Unlock.svg',
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                    obscureText: cubit.passwordSecure,
                  ),

                  const SizedBox(height: 20),

                  state is LoginLoadingState
                      ? const CircularProgressIndicator()
                      : CustomBTN(
                    onPressed: cubit.onLoginPressed,
                    text: 'Login',
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?"),
                      TextButton(
                        onPressed: () => AppNavigator.goTo(
                          context,
                          const RegisterView(),
                        ),
                        child: const Text('Register'),
                      )
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
  /*void login() async{
    if(formKey.currentState?.validate() == true){
      setState(() {
        isLoading = true;
      });
      var result = await APIHelper.login(username: emailController.text, password: passwordController.text);
      result.fold(
              (String error){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(error, style: TextStyle(color: AppColors.white),),
              backgroundColor: AppColors.error,
            ));
          },
              (UserModel userModel){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text('Login successfully\n Welcome ${userModel.username}', style: TextStyle(color: AppColors.white),),
              backgroundColor: AppColors.primary,
            ));
            Navigator.pushAndRemoveUntil(context,
                MaterialPageRoute(builder: (context)=> HomeView()),
                    (r)=> false
            );
          }
      );
      setState(() {
        isLoading = false;
      });
    }*/

  /*void register() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RegisterView()),
    );
  }*/


class UsernameDetails extends StatelessWidget {
  final username;
  final iconUsername;
  final TextEditingController controller;
  final action;
  const UsernameDetails({
    super.key,
    this.username,
    this.iconUsername,
    required this.controller,
    this.action
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 22.0,vertical: 8.0),
      child: TextFormField(
        controller: controller,
        validator: (String? value) {
          if(value == null || value.isEmpty == true){
            return 'This field is required';
          }
          else {
            return null;
          }
        },
        style: TextStyle(
            color: Colors.black,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500
        ),
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintText: username,
            prefixIcon: Container(
              width: 20,
              height: 20,
              padding: EdgeInsets.all(8),
              child: SvgPicture.asset(
                iconUsername,
                width: 24,
                height: 24,
              ),
            ),
            hintStyle: TextStyle(
                color: AppColors.hint,
                fontSize: 14.sp,
                fontWeight: FontWeight.w200
            ),
            contentPadding: REdgeInsets.symmetric(horizontal: 16, vertical: 22),

            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.r),
                borderSide: BorderSide(
                    color: Color(0xffCDCDCD),
                    width: 1
                )
            ),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.r),
                borderSide: BorderSide(
                    color: Color(0xffCDCDCD)
                )
            )
        ),
      ),
    );
  }
}
class PasswordUDetails extends StatelessWidget {
  final password;
  final iconPassword;
  final TextEditingController controller;
  final actionPassword;
  const PasswordUDetails({
    super.key,
    this.password,
    this.iconPassword,
    required this.controller,
    this.actionPassword
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 22.0,vertical: 8.0),
      child: TextFormField(
        controller: controller,
        validator: (String? value){
          // regex
          RegExp passwordRegex = RegExp(r'^[\w]{6,}$');
          bool result = passwordRegex.hasMatch(value??'');
          return result? null: 'Password must contain A-Z, a-z, 0-9 and at least 6 characters';
        },
        style: TextStyle(
            color: Colors.black,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500
        ),
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintText: password,
            suffixIcon: GestureDetector(
              onTap: () {
                print("Action clicked!");
              },
              child: Padding(
                padding: EdgeInsets.all(8),
                child: SvgPicture.asset(
                  "assets/icons/Unlock.svg",
                  width: 24,
                  height: 24,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            prefixIcon: Container(
              width: 20,
              height: 20,
              padding: EdgeInsets.all(8),
              child: SvgPicture.asset(
                iconPassword,
                width: 24,
                height: 24,
              ),
            ),
            hintStyle: TextStyle(
                color: AppColors.hint,
                fontSize: 14.sp,
                fontWeight: FontWeight.w200
            ),
            contentPadding: REdgeInsets.symmetric(horizontal: 16, vertical: 22),

            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.r),
                borderSide: BorderSide(
                    color: Color(0xffCDCDCD),
                    width: 1
                )
            ),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.r),
                borderSide: BorderSide(
                    color: Color(0xffCDCDCD)
                )
            )
        ),
      ),
    );
  }
}