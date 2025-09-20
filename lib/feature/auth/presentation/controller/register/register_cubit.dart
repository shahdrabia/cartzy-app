import 'package:bloc/bloc.dart';
import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/auth/data/api/auth_api.dart';
import 'package:cartzy_app/feature/auth/data/models/request/register_request_model.dart';
import 'package:cartzy_app/feature/auth/data/models/response/register_response_model.dart';
part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());

  Future<void> register(String name, String email, String password) async {
    emit(RegisterLoading());
    final request = RegisterRequestModel(
      name: name,
      email: email,
      password: password,
    );
    final result = await AuthApi.register(request);

    switch (result) {
      case NetworkSuccess<RegisterResponseModel>():
        emit(RegisterSuccess());
      case NetworkError<RegisterResponseModel>():
        emit(RegisterError());
    }
  }
}
