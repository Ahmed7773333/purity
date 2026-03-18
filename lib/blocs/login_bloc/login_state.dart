part of 'login_bloc.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

class LoginInitial extends LoginState {}

class LogingInState extends LoginState {}

class LoggedInState extends LoginState {
  final String token;

  const LoggedInState({required this.token});
  @override
  List<Object> get props => [token];
}

class ErrorLoginState extends LoginState {
  final String message;
  const ErrorLoginState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
