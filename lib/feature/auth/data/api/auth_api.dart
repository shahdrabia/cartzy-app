import 'dart:convert';
import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/auth/data/models/request/register_request_model.dart';
import 'package:cartzy_app/feature/auth/data/models/response/register_response_model.dart';
import 'package:http/http.dart' as http;

abstract class AuthApi {
  //https://api.escuelajs.co/api/v1/users/
  static Future<NetworkResult<RegisterResponseModel>> register(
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
}
