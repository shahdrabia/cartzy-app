import 'package:bloc/bloc.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  void login() {
    // TODO: implement login logic
  }
}
