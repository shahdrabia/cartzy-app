import 'dart:convert';

import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/home/data/model/response/home_response_model.dart';
import 'package:http/http.dart' as http;

class HomeApi {
  HomeApi._();
  static HomeApi? _instance;
  static HomeApi get instance => _instance ??= HomeApi._();
  Future<NetworkResult<List<HomeResponseModel>>> getcategory() async {
    //https://api.escuelajs.co/api/v1/categories/
    try {
      Uri url = Uri.https("api.escuelajs.co", "/api/v1/categories/");
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      var data = json.map((e) => HomeResponseModel.fromJson(e)).toList();
      return NetworkSuccess(data);
    } catch (e) {
      return NetworkError(e.toString());
    }
  }
}
