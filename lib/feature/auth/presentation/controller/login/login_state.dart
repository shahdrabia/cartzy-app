part of 'login_cubit.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class Loginloading extends LoginState {}

class Loginerror extends LoginState {}

class Loginsuccess extends LoginState {}
