import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widgets/custom_btn.dart';
import '../../../core/widgets/custom_from_field.dart';
import '../cubit/change_password_cubit/change_password_cubit.dart';
import '../cubit/change_password_cubit/change_password_state.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChangePasswordCubit(),
      child: BlocConsumer<ChangePasswordCubit, ChangePasswordState>(
        listener: (context, state) {
          if (state is ChangePasswordSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green),
            );
            Navigator.pop(context);
          }
          if (state is ChangePasswordError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          var cubit = context.read<ChangePasswordCubit>();
          return Scaffold(
            appBar: AppBar(title: const Text('Change Password')),
            body: SingleChildScrollView(
              padding: EdgeInsets.all(20.r),
              child: Form(
                key: cubit.formKey,
                child: Column(
                  children: [
                    Image.asset(
                        'assets/images/flag.png',
                        width: double.infinity,
                        height: 200.h,
                        fit: BoxFit.cover
                    ),
                    SizedBox(height: 20.h),

                    CustomFormField(
                      controller: cubit.oldPassword,
                      hintText: 'Old Password',
                      obscureText: true,
                      validator: (value) => value!.isEmpty ? 'Required' : null,
                    ),
                    SizedBox(height: 15.h),

                    CustomFormField(
                      controller: cubit.newPassword,
                      hintText: 'New Password',
                      obscureText: true,
                      validator: (value) => value!.length < 6 ? 'Too short' : null,
                    ),
                    SizedBox(height: 15.h),

                    CustomFormField(
                      controller: cubit.confirmPassword,
                      hintText: 'Confirm Password',
                      obscureText: true,
                      validator: (value) {
                        if (value != cubit.newPassword.text) return 'Not matching';
                        return null;
                      },
                    ),

                    SizedBox(height: 30.h),

                    state is ChangePasswordLoading
                        ? const CircularProgressIndicator()
                        : CustomBTN(
                      text: 'Save',
                      onPressed: () {
                        cubit.changePassword();
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}