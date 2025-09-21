import 'dart:convert';
import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/auth/data/models/request/login_request_model.dart';
import 'package:cartzy_app/feature/auth/data/models/request/register_request_model.dart';
import 'package:cartzy_app/feature/auth/data/models/response/login_response_model.dart';
import 'package:cartzy_app/feature/auth/data/models/response/register_response_model.dart';
import 'package:http/http.dart' as http;

class AuthApi {
  //https://api.escuelajs.co/api/v1/users/

  AuthApi._();
  static AuthApi? _instance;
  static AuthApi get instance => _instance ??= AuthApi._();
  Future<NetworkResult<RegisterResponseModel>> register(
      RegisterRequestModel req) async {
    try {
      Uri url = Uri.https("api.escuelajs.co", "/api/v1/users/");
      var response = await http.post(url, body: req.toJson());
      var json = jsonDecode(response.body);
      return NetworkSuccess(RegisterResponseModel.fromJson(json));
    } catch (e) {
      return NetworkError(e.toString());
    }
  }

  Future<NetworkResult<LoginResponseModel>> login(LoginRequestModel req) async {
    try {
      //https://api.escuelajs.co/api/v1/auth/login

      Uri url = Uri.https("api.escuelajs.co", "/api/v1/auth/login");
      var response = await http.post(url, body: req.toJson());
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return NetworkSuccess(LoginResponseModel.fromJson(json));
    } catch (e) {
      return NetworkError(e.toString());
    }
  }
}
