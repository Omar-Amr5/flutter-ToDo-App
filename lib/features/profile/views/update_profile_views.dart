import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/widgets/custom_btn.dart';
import '../../../core/widgets/custom_from_field.dart';
import '../../home/cubit/get_user_data_cubit/get_user_data_cubit.dart'; // مهم للتحديث
import '../cubit/update_user_name_cubit/update_user_name_cubit.dart';
import '../cubit/update_user_name_cubit/update_user_name_state.dart';

class UpdateProfileView extends StatelessWidget {
  const UpdateProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UpdateProfileCubit(),
      child: BlocConsumer<UpdateProfileCubit, UpdateProfileState>(
        listener: (context, state) {
          if (state is UpdateProfileSuccess) {
            context.read<GetUserDataCubit>().getUserDataPressed();

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green),
            );
            Navigator.pop(context);
          }
          if (state is UpdateProfileError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          var cubit = context.read<UpdateProfileCubit>();
          return Scaffold(
            appBar: AppBar(title: const Text('Update Profile')),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  Image.asset(
                      'assets/images/flag.png',
                      width: double.infinity,
                      height: 250.h,
                      fit: BoxFit.cover
                  ),
                  Padding(
                    padding: EdgeInsets.all(20.r),
                    child: CustomFormField(
                      controller: cubit.nameController,
                      hintText: 'Username',
                    ),
                  ),
                  const SizedBox(height: 10),

                  state is UpdateProfileLoading
                      ? const CircularProgressIndicator()
                      : CustomBTN(
                    text: 'Save',
                    onPressed: () {
                      cubit.updateName();
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}