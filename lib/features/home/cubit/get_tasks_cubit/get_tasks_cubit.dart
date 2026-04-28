import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/task_model.dart';
import '../../data/repo/home_repo.dart';
import 'get_tasks_state.dart';

class GetTasksCubit extends Cubit<GetTasksState>{
  GetTasksCubit() : super(GetTasksInitialState());
  static GetTasksCubit get(context) => BlocProvider.of(context);

  void getTasks()async
  {
    emit(GetTasksLoadingState());
    HomeRepo repo = HomeRepo();
    var result = await repo.getTasks();
    result.fold((error)=> emit(GetTasksErrorState(error: error)),
            (List<TaskModel> tasks)=> emit(GetTasksSuccessState(tasks: tasks)));
  }
}