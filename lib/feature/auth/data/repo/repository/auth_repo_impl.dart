import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/auth/data/models/request/login_request_model.dart';
import 'package:cartzy_app/feature/auth/data/models/request/register_request_model.dart';
import 'package:cartzy_app/feature/auth/data/models/response/login_response_model.dart';
import 'package:cartzy_app/feature/auth/data/models/response/register_response_model.dart';
import 'package:cartzy_app/feature/auth/data/repo/data_scource/auth_data_scource_contract.dart';
import 'package:cartzy_app/feature/auth/data/repo/data_scource/auth_data_source_impl.dart';
import 'package:cartzy_app/feature/auth/data/repo/repository/auth_repo_contract.dart';

class AuthRepositoryImplement implements AuthRepositoryContract {
  AuthRepositoryImplement(this._datasourceremote);

  final AuthRemoteDataScourceContract _datasourceremote;

  @override
  Future<NetworkResult<RegisterResponseModel>> register(
          RegisterRequestModel request) =>
      _datasourceremote.register(request);

  @override
  Future<NetworkResult<LoginResponseModel>> login(LoginRequestModel request) =>
      _datasourceremote.login(request);
}

AuthRepositoryContract injectableAuthrepo() =>
    AuthRepositoryImplement(injectableAuthDataSource());
