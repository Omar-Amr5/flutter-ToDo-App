import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/widgets/custom_btn.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/image_manager.dart';
import '../../home/data/model/task_model.dart';
import '../cubit/updata_task_cubit/updata_task_cubit.dart';
import '../cubit/updata_task_cubit/updata_task_state.dart';

class UpdateTaskView extends StatelessWidget {
  const UpdateTaskView({super.key, required this.taskModel});
  final TaskModel taskModel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UpdateTaskCubit(taskModel),
      child: BlocConsumer<UpdateTaskCubit, UpdateTaskState>(
        listener: (context, state) {
          if (state is UpdateTaskSuccessState || state is DeleteTaskSuccessState) {
            Navigator.pop(context, true);
          }
          if (state is UpdateTaskErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          var cubit = UpdateTaskCubit.get(context);
          return Scaffold(
            backgroundColor: AppColors.scaffoldBackground,
            appBar: AppBar(
              backgroundColor: AppColors.scaffoldBackground,
              title: const Text('Edit Task'),
              actions: [
                IconButton(
                  onPressed: cubit.onDeleteTask,
                  icon: const Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
            body: SingleChildScrollView(
              padding: REdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: cubit.formKey,
                child: Column(
                  children: [
                    SizedBox(height: 30.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20.r),
                      child: ImageManager(
                        unselectedImageBuilder: Image.asset(AppAssets.flag, height: 200.h, width: 250.w, fit: BoxFit.cover),
                        networkImageBuilder: taskModel.imagePath == null
                            ? null
                            : Image.network(taskModel.imagePath!, height: 200.h, width: 250.w, fit: BoxFit.cover),
                        selectedImageBuilder: (String path) {
                          cubit.image = XFile(path);
                          return Image.file(File(path), height: 200.h, width: 250.w, fit: BoxFit.cover);
                        },
                        onImageSelected: (path) {},
                      ),
                    ),
                    SizedBox(height: 30.h),
                    CustomTextField(
                      controller: cubit.title,
                      hint: 'Title',
                      validator: (value) => (value == null || value.isEmpty) ? 'Required' : null,
                    ),
                    SizedBox(height: 15.h),
                    CustomTextField(
                      controller: cubit.description,
                      hint: 'Description',
                    ),
                    SizedBox(height: 40.h),
                    state is UpdateTaskLoadingState
                        ? const CircularProgressIndicator()
                        : Column(
                      children: [
                        CustomBTN(
                          text: 'Update Task',
                          onPressed: cubit.onUpdateTaskPressed,
                        ),
                      ],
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


















/*import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/network/api_helper.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/widgets/custom_btn.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/image_manager.dart';
import '../../home/data/model/task_model.dart';
import '../cubit/updata_task_cubit/updata_task_cubit.dart';
import '../cubit/updata_task_cubit/updata_task_state.dart';

class UpdateTaskView extends StatefulWidget {
  const UpdateTaskView({super.key, required this.taskModel});
  final TaskModel taskModel;
  @override
  State<UpdateTaskView> createState() => _UpdateTaskViewState();
}

class _UpdateTaskViewState extends State<UpdateTaskView> {
  // 1. امسح الـ Controllers والـ FormKey من هنا خالص
  String? imagePath;

  @override
  Widget build(BuildContext context) {
    // 2. عرف متغير للـ cubit عشان الكود يبقى أنظف
    var cubit = UpdateTaskCubit.get(context);

    return BlocConsumer<UpdateTaskCubit, UpdateTaskState>(
      listener: (context, state) {
        if (state is UpdateTaskSuccessState) {
          Navigator.pop(context, true);
        }
        if (state is UpdateTaskErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          appBar: AppBar(
            backgroundColor: AppColors.scaffoldBackground,
            title: const Text('Update Task'),
          ),
          body: SingleChildScrollView(
            padding: REdgeInsets.symmetric(horizontal: 20),
            child: Center(
              child: Form(
                // 3. استخدم الـ key اللي جوه الـ cubit
                key: cubit.formKey,
                child: Column(
                  children: [
                    SizedBox(height: 45.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20.r),
                      child: ImageManager(
                        unselectedImageBuilder: Image.asset(AppAssets.flag, height: 207.h, width: 260.w, fit: BoxFit.cover),
                        networkImageBuilder: widget.taskModel.imagePath == null
                            ? null
                            : Image.network(widget.taskModel.imagePath!, height: 207.h, width: 260.w, fit: BoxFit.cover),
                        selectedImageBuilder: (String path) {
                          // 4. حدث الصورة في الـ cubit
                          cubit.image = XFile(path);
                          return Image.file(File(path), height: 207.h, width: 260.w, fit: BoxFit.cover);
                        },
                        onImageSelected: (path) {},
                      ),
                    ),
                    SizedBox(height: 30.h),
                    CustomTextField(
                      // 5. استخدم الـ controller اللي جوه الـ cubit
                      controller: cubit.title,
                      hint: 'Title',
                      validator: (String? value) {
                        if (value == null || value.isEmpty) return 'This field is required';
                        return null;
                      },
                    ),
                    SizedBox(height: 15.h),
                    CustomTextField(
                      // 6. استخدم الـ controller اللي جوه الـ cubit
                      controller: cubit.description,
                      hint: 'Description',
                    ),
                    SizedBox(height: 15.h),
                    // 7. حالة الـ Loading عشان الزرار يختفي ويظهر Indicator
                    state is UpdateTaskLoadingState
                        ? const CircularProgressIndicator()
                        : CustomBTN(
                      text: 'Update Task',
                      onPressed: () {
                        cubit.onUpdateTaskPressed();
                      },
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}*/