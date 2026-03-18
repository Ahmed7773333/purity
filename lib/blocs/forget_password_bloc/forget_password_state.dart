part of 'forget_password_bloc.dart';

abstract class ForgetPasswordState extends Equatable {
  const ForgetPasswordState();

  @override
  List<Object> get props => [];
}

class ForgetPasswordInitial extends ForgetPasswordState {}

// Check Phone
class TruePhoneState extends ForgetPasswordState {
  final String token;

  const TruePhoneState({required this.token});
  @override
  List<Object> get props => [token];
}

class FalsePhoneState extends ForgetPasswordState {}

// VerifyCode
class TrueVerifyCodeState extends ForgetPasswordState {}

class FalseVerifyCodeState extends ForgetPasswordState {}

// Reset Password
class DoneResetPasswordState extends ForgetPasswordState {
  final String token;

  const DoneResetPasswordState({required this.token});
  @override
  List<Object> get props => [token];
}

class FaildResetPasswordState extends ForgetPasswordState {}

// General on Page
class LoadingForgetPasswordState extends ForgetPasswordState {}

class ErrorForgetPasswordState extends ForgetPasswordState {
  final String message;
  const ErrorForgetPasswordState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
