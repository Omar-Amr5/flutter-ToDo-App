import 'package:dartz/dartz.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';

class UserRepo {
  APIHelper apiHelper = APIHelper();

  Future<Either<String, String>> updateProfile({required String name}) async {
    try {
      var response = await apiHelper.postRequest(
        endPoint: 'update-profile', // تأكد من المسار من الـ API Document
        isProtected: true,
        data: {'name': name},
      );
      return response.status ? right(response.message) : left(response.message);
    } catch (e) {
      return left("حدث خطأ ما");
    }
  }

  Future<Either<String, String>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      var response = await apiHelper.postRequest(
        endPoint: 'change-password',
        isProtected: true,
        data: {
          'old_password': oldPassword,
          'new_password': newPassword,
          'password_confirmation': confirmPassword,
        },
      );
      return response.status ? right(response.message) : left(response.message);
    } catch (e) {
      return left("error");
    }
  }
}