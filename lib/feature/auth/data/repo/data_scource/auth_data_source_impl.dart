import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/auth/data/api/auth_api.dart';
import 'package:cartzy_app/feature/auth/data/models/request/login_request_model.dart';
import 'package:cartzy_app/feature/auth/data/models/request/register_request_model.dart';
import 'package:cartzy_app/feature/auth/data/models/response/login_response_model.dart';
import 'package:cartzy_app/feature/auth/data/models/response/register_response_model.dart';
import 'package:cartzy_app/feature/auth/data/repo/data_scource/auth_data_scource_contract.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataScourceContract {
  AuthRemoteDataSourceImpl(this._authApi);
  final AuthApi _authApi;
  @override
  Future<NetworkResult<RegisterResponseModel>> register(
          RegisterRequestModel request) =>
      _authApi.register(request);

  @override
  Future<NetworkResult<LoginResponseModel>> login(LoginRequestModel request) =>
      _authApi.login(request);
}

AuthRemoteDataScourceContract injectableAuthDataSource() =>
    AuthRemoteDataSourceImpl(AuthApi.instance);
