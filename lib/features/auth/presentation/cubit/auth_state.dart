part of 'auth_cubit.dart';

@immutable
abstract class AuthState {}

class AuthInitial extends AuthState {}

class SignUpLoadingState extends AuthState {}

class SignUpSuccessState extends AuthState {
  final String message;
  SignUpSuccessState({required this.message});
}
class SignUpFailureState extends AuthState {

  final String errorMessage;
  SignUpFailureState({required this.errorMessage});
}
class SignInLoadingState extends AuthState {}

class SignInSuccessState extends AuthState {}

class SignInFailureState extends AuthState {
  final String errorMessage;
  SignInFailureState({required this.errorMessage});
}

final class UploadProfilePic extends AuthState {}
class GetUserLoadingState extends AuthState {}
class GetUserSuccessState extends AuthState {
  final UserModel userModel;
  GetUserSuccessState({required this.userModel});
}

class GetUserFailureState extends AuthState {
  final String errorMessage;
  GetUserFailureState({required this.errorMessage});
}


