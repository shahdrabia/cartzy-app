import 'package:bloc/bloc.dart';
import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/auth/data/models/request/login_request_model.dart';
import 'package:cartzy_app/feature/auth/data/models/response/login_response_model.dart';

import 'package:cartzy_app/feature/auth/data/repo/repository/auth_repo_contract.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._repository) : super(LoginInitial());

  final AuthRepositoryContract _repository;

  Future<void> login(String email, String password) async {
    emit(Loginloading());
    final data = LoginRequestModel(
      email: email,
      password: password,
    );
    final result = await _repository.login(data);

    switch (result) {
      case NetworkSuccess<LoginResponseModel>():
        emit(Loginsuccess());
      case NetworkError<LoginResponseModel>():
        emit(Loginerror());
    }
  }
}
