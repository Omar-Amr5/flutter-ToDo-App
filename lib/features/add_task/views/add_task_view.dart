import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/helper/app_popup.dart';
import '../../../core/helper/app_validator.dart';
import '../../../core/network/api_helper.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/widgets/custom_btn.dart';
import '../../../core/widgets/custom_from_field.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/image_manager.dart';
import '../../home/cubit/get_tasks_cubit/get_tasks_cubit.dart';
import '../cubit/add_task_cubit/add_task_cubit.dart';
import '../cubit/add_task_cubit/add_task_state.dart';

class AddTaskView extends StatelessWidget {
  const AddTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddTaskCubit(),
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackground,
        appBar: AppBar(
          title: const Text('Add Task'),
          backgroundColor: AppColors.scaffoldBackground,
          elevation: 0,
        ),
        body: BlocConsumer<AddTaskCubit, AddTaskState>(
          listener: (context, state) {
            if (state is AddTaskSuccessState) {
              Navigator.pop(context, true);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Task Added!")),
              );
            }
            if (state is AddTaskErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error), backgroundColor: Colors.red),
              );
            }
          },
          builder: (context, state) {
            var cubit = AddTaskCubit.get(context);
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: cubit.formKey,
                child: Column(
                  children: [
                    SizedBox(height: 20.h),

                    ImageManager(
                      unselectedImageBuilder: Image.asset('assets/images/flag.png', height: 200.h, width: 250.w, fit: BoxFit.cover),
                      selectedImageBuilder: (path) {
                        cubit.image = XFile(path);
                        return Image.file(File(path), height: 200.h, width: 250.w, fit: BoxFit.cover);
                      },
                      onImageSelected: (path) {},
                    ),

                    SizedBox(height: 25.h),

                    CustomFormField(

                      controller: cubit.title,
                      hintText: 'Title',
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please enter title';
                        return null;
                      },
                    ),

                    SizedBox(height: 15.h),

                    CustomFormField(
                      controller: cubit.description,
                      hintText: 'Description',
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please enter description';
                        return null;
                      },
                    ),

                    SizedBox(height: 15.h),

                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "Group",
                        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.r), borderSide: BorderSide.none),
                      ),
                      items: [
                        _buildDropdownItem(icon: Icons.home_filled, label: "Home", color: Colors.pink),
                        _buildDropdownItem(icon: Icons.person, label: "Personal", color: Colors.green),
                        _buildDropdownItem(icon: Icons.business_center, label: "Work", color: Colors.black),
                      ],
                      onChanged: (value) {},
                    ),

                    SizedBox(height: 15.h),

                    CustomFormField(
                      controller: TextEditingController(),
                      hintText: 'End Time',
                      prefix: const Icon(Icons.calendar_month, color: Colors.green),
                    ),

                    SizedBox(height: 30.h),

                    state is AddTaskLoadingState
                        ? const CircularProgressIndicator()
                        : CustomBTN(
                      text: 'Add Task',
                      onPressed: () {
                        cubit.onAddTaskPressed();
                      },
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  DropdownMenuItem<String> _buildDropdownItem({required IconData icon, required String label, required Color color}) {
    return DropdownMenuItem(
      value: label,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(width: 12.w),
          Text(label),
        ],
      ),
    );
  }
}







/*class AddTaskView extends StatefulWidget {
  const AddTaskView({super.key});

  @override
  State<AddTaskView> createState() => _AddTaskViewState();
}

class _AddTaskViewState extends State<AddTaskView> {
  final title = TextEditingController();
  final desc = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String? imagePath;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        title: Text('Add Task'),
      ),
      body: SingleChildScrollView(
        padding: REdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: Form(
            key: formKey,
            child: Column(
              children:
              [
                SizedBox(height: 45.h,),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: ImageManager(
                      unselectedImageBuilder: Image.asset(AppAssets.flag,
                        height: 207.h,
                        width: 260.w,
                        fit: BoxFit.cover,
                      ),
                      // networkImageBuilder: Image.network('https://res.cloudinary.com/dot3oekpp/image/upload/v1775208484/todos/iboc1rtvuxfmwmpc1q45.jpg',
                      //   height: 207.h,
                      //   width: 260.w,
                      //   fit: BoxFit.cover,
                      // ),
                      selectedImageBuilder: (String path){
                        imagePath = path;
                        return Image.file(
                          File(path),
                          height: 207.h,
                          width: 260.w,
                          fit: BoxFit.cover,
                        );
                      }, onImageSelected: (path) {  },
                  ),
                ),

                SizedBox(height: 30.h,),
                CustomTextField(
                  controller: title,
                  hint: 'Title',
                  validator: (String? value){
                    if(value == null || value.isEmpty == true){
                      return 'This field is required';
                    }
                    return null;
                  },

                ),
                SizedBox(height: 15.h,),
                CustomTextField(
                  controller: desc,
                  hint: 'Description',
                ),
                SizedBox(height: 15.h,),
                CustomBTN(text: 'Add Task', onPressed: onAddTaskPressed)

              ],
            ),
          ),
        ),
      ),
    );
  }
  /*onAddTaskPressed() async{
    if(formKey.currentState?.validate() == true){
      var result = await APIHelper.addTask(
          title: title.text,
          description: desc.text,
          imagePath: imagePath
      );
      result.fold(
              (errorMsg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(errorMsg, style: TextStyle(color: AppColors.white),),
            backgroundColor: AppColors.error,
          )),
              (successMsg){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(successMsg),
                backgroundColor: AppColors.primary,
              ),
            );

            if(!mounted) return;
            Navigator.pop(context, true);
          }
      );
    }
  }*/


}*/