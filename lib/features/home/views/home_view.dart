import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/features/home/views/widgets/task_item_builder.dart';

import '../../../core/helper/app_navigator.dart';
import '../../../core/utils/app_colors.dart';
import '../../add_task/views/add_task_view.dart';
import '../../auth/views/login_view.dart';
import '../../profile/views/profile_view.dart';
import '../cubit/get_tasks_cubit/get_tasks_cubit.dart';
import '../cubit/get_tasks_cubit/get_tasks_state.dart';
import '../cubit/get_user_data_cubit/get_user_data_cubit.dart';
import '../cubit/get_user_data_cubit/get_user_data_state.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: BlocBuilder<GetTasksCubit, GetTasksState>(
        builder: (context, state) {
          if (state is GetTasksSuccessState && state.tasks.isEmpty) {
            return FloatingActionButton(
              onPressed: () async {
                bool added = await AppNavigator.goTo(context, const AddTaskView()) ?? false;
                if (added) {
                  GetTasksCubit.get(context).getTasks();
                }
              },
              backgroundColor: Colors.transparent,
              elevation: 0,
              child: SvgPicture.asset(
                'assets/icons/addTask.svg',
                width: 70.w,
                height: 70.h,
              ),
            );
          }
          return const SizedBox();
        },
      ),

      appBar: AppBar(
        title: BlocBuilder<GetUserDataCubit, GetUserDataState>(
          builder: (context, state) {
            if (state is GetUserDataSuccessState) {
              return Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      await AppNavigator.goTo(context, const ProfileView());
                      // GetUserDataCubit.get(context).getUserDataPressed();
                    },
                    child: CircleAvatar(
                      radius: 25.r,
                      backgroundImage: state.user.imagePath != null && state.user.imagePath!.isNotEmpty
                          ? NetworkImage(state.user.imagePath!)
                          : const AssetImage('assets/images/flag.png') as ImageProvider,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hello!', style: TextStyle(color: AppColors.hint, fontSize: 15.sp)),
                      Text(state.user.username ?? '', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              );
            }
            return const SizedBox();
          },
        ),
        actions: [
          BlocBuilder<GetTasksCubit, GetTasksState>(
            builder: (context, state) {
              if (state is GetTasksSuccessState && state.tasks.isNotEmpty) {

                return GestureDetector(
                  onTap: () async {
                    bool added = await AppNavigator.goTo(context, const AddTaskView()) ?? false;
                    if (added) {
                      GetTasksCubit.get(context).getTasks();
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: SvgPicture.asset(
                      'assets/icons/Plus.svg',
                      width: 32.w,
                      height: 32.h,
                    ),
                  ),
                );
              }
              return const SizedBox();
            },
          ),
          IconButton(
            onPressed: () async {
              var pref = await SharedPreferences.getInstance();
              pref.clear();
              AppNavigator.goTo(context, const LoginView(), replaceAll: true);
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),

      body: BlocBuilder<GetTasksCubit, GetTasksState>(
        builder: (context, state) {
          if (state is GetTasksLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is GetTasksErrorState) {
            return Center(child: Text(state.error));
          }

          if (state is GetTasksSuccessState) {
            if (state.tasks.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/noTask.svg',
                      width: 375.w,
                      height: 367.h,
                    ),
                  ],
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () async {
                GetTasksCubit.get(context).getTasks();
              },
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(20.r),
                      child: Row(
                        children: [
                          Text(
                            'Tasks',
                            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 10.w),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Text(
                              '${state.tasks.length}',
                              style: TextStyle(color: Colors.green, fontSize: 12.sp, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                            (context, index) => TaskItemBuilder(
                          task: state.tasks[index],
                        ),
                        childCount: state.tasks.length,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}




/*class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => GetTasksCubit()..getTasks()),
        BlocProvider(create: (_) => GetUserDataCubit()..getUserDataPressed()),
      ],
      child: Scaffold(
        floatingActionButton: BlocBuilder<GetTasksCubit, GetTasksState>(
          builder: (context, state) {
            if (state is GetTasksSuccessState && state.tasks.isEmpty) {
              return FloatingActionButton(
                onPressed: () async {
                  bool added = await AppNavigator.goTo(context, const AddTaskView()) ?? false;
                  if (added) {
                    GetTasksCubit.get(context).getTasks();
                  }
                },
                backgroundColor: Colors.transparent,
                elevation: 0,
                child: SvgPicture.asset(
                  'assets/icons/addTask.svg',
                  width: 70,
                  height: 70,
                ),
              );
            }
            return const SizedBox();
          },
        ),

        // app bar
        appBar: AppBar(
          title: BlocBuilder<GetUserDataCubit, GetUserDataState>(
            builder: (context, state) {
              if (state is GetUserDataSuccessState) {
                return Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        AppNavigator.goTo(context, const ProfileView());
                      },
                      child: CircleAvatar(
                        radius: 25.r,
                        backgroundImage: state.user.imagePath != null && state.user.imagePath!.isNotEmpty
                            ? NetworkImage(state.user.imagePath!)
                            : const AssetImage('assets/images/flag.png') as ImageProvider,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hello!',
                          style: TextStyle(
                            color: AppColors.hint,
                            fontSize: 15.sp,
                          ),
                        ),
                        Text(state.user.username ?? '', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                      ],
                    )
                  ],
                );
              }
              return const SizedBox();
            },
          ),
          actions: [
            BlocBuilder<GetTasksCubit, GetTasksState>(
              builder: (context, state) {
                if (state is GetTasksSuccessState && state.tasks.isNotEmpty) {
                  return IconButton(
                    onPressed: () async {
                      bool added = await AppNavigator.goTo(context, const AddTaskView()) ?? false;
                      if (added) {
                        GetTasksCubit.get(context).getTasks();
                      }
                    },
                    icon: Container(
                      padding: const EdgeInsets.all(2),
                      child: SvgPicture.asset(
                        'assets/icons/Plus.svg',
                        width: 50.w,
                        height: 50.h,
                      ),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
            IconButton(
              onPressed: () async {
                var pref = await SharedPreferences.getInstance();
                pref.remove('access_token');
                pref.remove('refresh_token');
                AppNavigator.goTo(context, const LoginView(), replaceAll: true);
              },
              icon: const Icon(Icons.logout),
            )
          ],
        ),

        // body
        body: BlocBuilder<GetTasksCubit, GetTasksState>(
          builder: (context, state) {
            if (state is GetTasksLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is GetTasksErrorState) {
              return Center(child: Text(state.error));
            }

            if (state is GetTasksSuccessState) {
              if (state.tasks.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        'assets/icons/noTask.svg',
                        width: 375.w,
                        height: 367.h,
                      ),
                    ],
                  ),
                );
              }
              return RefreshIndicator(
                onRefresh: () async {
                  GetTasksCubit.get(context).getTasks();
                },
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(20.r),
                        child: Row(
                          children: [
                            Text(
                              'Tasks',
                              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(width: 10.w),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Text(
                                '${state.tasks.length}',
                                style: TextStyle(color: Colors.green, fontSize: 12.sp, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                              (context, index) => TaskItemBuilder(
                            task: state.tasks[index],
                          ),
                          childCount: state.tasks.length,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}*/