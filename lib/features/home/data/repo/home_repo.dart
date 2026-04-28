import 'package:dartz/dartz.dart';

import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';
import '../../../auth/data/model/user_model.dart';
import '../model/get_tasks_response_model.dart';
import '../model/task_model.dart';

class HomeRepo {
  APIHelper apiHelper = APIHelper();
  Future<Either<String, List<TaskModel>>> getTasks()async
  {
    try{
      var response = await apiHelper.getRequest(
          endPoint: EndPoints.getTasks,
      );
      var getTasksModel = GetTasksReponseModel.fromJson(response.data as Map<String,dynamic>);
      if(response.status){
        return right(getTasksModel.tasks??[]);
      }
      else{
        return left(response.message);
      }
    }
    catch(e){
      return left(ApiResponse.fromError(e).message);
    }
  }


  Future<Either<String, UserModel>> getUserData() async{
    try{

      var response = await apiHelper.getRequest(
          endPoint: EndPoints.getUserData,
      );
      if(response.status){
        UserModel user = UserModel.fromJson((response.data as Map<String,dynamic>)['user'] as Map<String,dynamic>);
        return right(user);
      }
      else{
        return left(response.message);
      }

    }
    catch(e){
      return left(ApiResponse.fromError(e).message);
    }
  }
}