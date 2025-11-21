import 'package:blabn/consts.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  Future<bool> checkAuth() async {
    return false;
  }

  Future login(String email, String password) async {
    try {
      final res = await dio.post('/login', data: {'email': email, 'password': password});
      print(res.data);
      return true;
    } on DioException catch (e) {
      print(e.response!.data);
      if (e.response?.statusCode == 400) {
        return false;
      }
    }
  }

  Future register({required String name, required String email, required String password, required String secQuestion, required String secQuestionAnswer}) async {
    try {
      final res = await dio.post('/register', data: {'name': name,'email': email, 'password': password, 'security_question': secQuestion, 'security_question_answer': secQuestionAnswer});
      print(res.data);
      return true;
    } on DioException catch (e) {
      print(e.response!.data);
      if (e.response?.statusCode == 400) {
        return false;
      }
    }
  }
}