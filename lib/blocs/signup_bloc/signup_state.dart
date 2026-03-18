part of 'signup_bloc.dart';

abstract class SignupState extends Equatable {
  const SignupState();

  @override
  List<Object> get props => [];
}

class SignupInitial extends SignupState {}

class SigningUpState extends SignupState {}

class SignedUpState extends SignupState {
  final String token;

  const SignedUpState({required this.token});
  @override
  List<Object> get props => [token];
}

class ErrorSignupState extends SignupState {
  final String message;
  const ErrorSignupState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
