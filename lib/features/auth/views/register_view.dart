import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:todo_app/core/widgets/custom_from_field.dart';
import 'package:todo_app/features/auth/views/login_view.dart';

import '../../../core/helper/app_navigator.dart';
import '../../../core/helper/app_validator.dart';
import '../../../core/network/api_helper.dart';
import '../../../core/translation/translation_keys.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/widgets/custom_btn.dart';
import '../../../core/widgets/image_manager.dart';
import '../../home/views/home_view.dart';
import '../cubits/register/register_cubit.dart';
import '../cubits/register/register_state.dart';
import '../data/model/user_model.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context)=> RegisterCubit(),
        child: Scaffold(
          body: BlocConsumer<RegisterCubit, RegisterState>(
            listener: (context, state){
              if(state is RegisterError){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(state.error, style: TextStyle(color: AppColors.white),),
                  backgroundColor: AppColors.error,
                ));
              }
              else if(state is RegisterSuccess){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text('Register successfully', style: TextStyle(color: AppColors.white),),
                  backgroundColor: AppColors.primary,
                ));
                Navigator.pushAndRemoveUntil(context,
                    MaterialPageRoute(builder: (context)=> LoginView()),
                        (r)=> false
                );
              }
            },
            builder: (context, state){
              var cubit = RegisterCubit.get(context);
              return SafeArea(
                  child: Form(
                    key: cubit.formKey,
                    child: SingleChildScrollView(
                      child: Column(
                        children:
                        [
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

                          Padding(
                            padding: const EdgeInsets.only(left: 15.0, right: 15.0),
                            child: CustomFormField(
                              controller: cubit.emailController,
                              hintText: "Email",
                              leftIcon: SizedBox(
                                width: 24.w,
                                height: 24.h,
                                child: SvgPicture.asset(
                                  'assets/icons/Profile.svg',
                                  fit: BoxFit.scaleDown,
                                ),
                              )
                            )
                          ),
                        SizedBox(height: 5,),
                        Padding(
                            padding: const EdgeInsets.only(left: 15.0, right: 15.0),
                            child: CustomFormField(
                              controller: cubit.passwordController,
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
                            )
                        ),
                          SizedBox(height: 5,),
                          Padding(
                              padding: const EdgeInsets.only(left: 15.0, right: 15.0),
                              child: CustomFormField(
                                controller: cubit.confirmPassword,
                                hintText: "Confirm Password",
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
                              )
                          ),


                          SizedBox(height: 20,),

                         CustomBTN(text: TranslationKeys.register.tr, onPressed: state is RegisterLoading?
                           null: cubit.register,
                         ),
                          if(state is RegisterLoading)
                            CircularProgressIndicator(color: AppColors.primary,),
                          SizedBox(height: 30),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text("Don't have an account?"),
                              TextButton(
                                onPressed: () => AppNavigator.goTo(
                                  context,
                                  const LoginView(),
                                ),
                                child: const Text('Login'),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
              );
            },
          ),
        )
    );
  }
}
class UsernameRDetails extends StatelessWidget {
  final username;
  final iconUsername;
  final TextEditingController controller;
  final action;
  const UsernameRDetails({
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
class PasswordRDetails extends StatelessWidget {
  final password;
  final iconPassword;
  final TextEditingController controller;
  final actionPassword;
  const PasswordRDetails({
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
class ConfirmPasswordRDetails extends StatelessWidget {
  final password;
  final iconPassword;
  final actionPassword;
  const ConfirmPasswordRDetails({
    super.key,
    this.password,
    this.iconPassword,
    this.actionPassword
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 22.0,vertical: 8.0),
      child: TextFormField(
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