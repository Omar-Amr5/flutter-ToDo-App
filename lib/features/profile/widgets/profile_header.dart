import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../home/cubit/get_user_data_cubit/get_user_data_cubit.dart';
import '../../home/cubit/get_user_data_cubit/get_user_data_state.dart';
import '../../../core/utils/app_colors.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetUserDataCubit, GetUserDataState>(
      builder: (context, state) {
        if (state is GetUserDataSuccessState) {
          return Row(
            children: [
              CircleAvatar(
                radius: 35.r,
                backgroundImage: state.user.imagePath != null &&
                    state.user.imagePath!.isNotEmpty
                    ? NetworkImage(state.user.imagePath!)
                    : const AssetImage('assets/images/flag.png') as ImageProvider,
              ),
              SizedBox(width: 15.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello!',
                    style: TextStyle(
                      color: AppColors.hint,
                      fontSize: 16.sp,
                    ),
                  ),
                  Text(
                    state.user.username ?? 'User',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
            ],
          );
        }
        return const CircularProgressIndicator();
      },
    );
  }
}