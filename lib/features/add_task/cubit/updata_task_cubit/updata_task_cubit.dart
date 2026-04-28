import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../home/data/model/task_model.dart';
import '../../data/repo/task_repo.dart';
import 'updata_task_state.dart';

class UpdateTaskCubit extends Cubit<UpdateTaskState> {
  final TaskModel taskModel;
  final TaskRepo repo = TaskRepo();

  UpdateTaskCubit(this.taskModel) : super(UpdateTaskInitialState()) {
    title.text = taskModel.title ?? '';
    description.text = taskModel.description ?? '';
  }

  static UpdateTaskCubit get(context) => BlocProvider.of(context);

  var title = TextEditingController();
  var description = TextEditingController();
  var formKey = GlobalKey<FormState>();
  XFile? image;

  void pickImage() async {
    image = await ImagePicker().pickImage(source: ImageSource.gallery);
    emit(UpdateTaskImageChangedState());
  }

  void onUpdateTaskPressed() async {
    if (formKey.currentState?.validate() == true) {
      emit(UpdateTaskLoadingState());
      var result = await repo.updateTask(
        taskId: taskModel.id!,
        title: title.text,
        description: description.text,
        image: image,
      );
      result.fold(
            (error) => emit(UpdateTaskErrorState(error)),
            (success) => emit(UpdateTaskSuccessState()),
      );
    }
  }

  void onDeleteTask() async {
    emit(UpdateTaskLoadingState());
    var result = await repo.deleteTask(taskId: taskModel.id!);
    result.fold(
          (error) => emit(UpdateTaskErrorState(error)),
          (success) => emit(DeleteTaskSuccessState()),
    );
  }
}