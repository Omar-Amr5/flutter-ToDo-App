import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/features/profile/views/settings_views.dart';
import 'package:todo_app/features/profile/views/update_profile_views.dart';

import '../../../core/helper/app_navigator.dart';
import '../../../core/utils/app_colors.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_option_tile.dart';
import 'change_password_views.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(title: const Text('Profile'), backgroundColor: Colors.transparent),
      body: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          children: [
            const ProfileHeader(),
            SizedBox(height: 30.h),

            ProfileOptionTile(
              title: 'Profile',
              icon: Icons.person_outline,
              onTap: () => AppNavigator.goTo(context, const UpdateProfileView()),
            ),
            ProfileOptionTile(
              title: 'Change Password',
              icon: Icons.lock_outline,
              onTap: () => AppNavigator.goTo(context, const ChangePasswordView()),
            ),
            ProfileOptionTile(
              title: 'Settings',
              icon: Icons.settings_outlined,
              onTap: () => AppNavigator.goTo(context, const SettingsView()),
            ),
          ],
        ),
      ),
    );
  }
}