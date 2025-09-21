import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/auth/data/models/request/login_request_model.dart';
import 'package:cartzy_app/feature/auth/data/models/request/register_request_model.dart';
import 'package:cartzy_app/feature/auth/data/models/response/login_response_model.dart';
import 'package:cartzy_app/feature/auth/data/models/response/register_response_model.dart';

abstract class AuthRemoteDataScourceContract {
  Future<NetworkResult<RegisterResponseModel>> register(
      RegisterRequestModel request);

  Future<NetworkResult<LoginResponseModel>> login(LoginRequestModel request);
}

abstract class AuthRlLocalDataScourceContract {}
