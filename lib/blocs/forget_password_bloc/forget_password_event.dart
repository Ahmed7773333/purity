part of 'forget_password_bloc.dart';

abstract class ForgetPasswordEvent extends Equatable {
  const ForgetPasswordEvent();

  @override
  List<Object> get props => [];
}

class CheckPhoneNumberEvent extends ForgetPasswordEvent {
  final String phone;

  const CheckPhoneNumberEvent({required this.phone});

  @override
  List<Object> get props => [phone];
}

class SetStateLoadingEvent extends ForgetPasswordEvent {}

class CheckVerifycodeEvent extends ForgetPasswordEvent {
  final String token;
  final String verifyCode;

  const CheckVerifycodeEvent({required this.token, required this.verifyCode});

  @override
  List<Object> get props => [token, verifyCode];
}

class ChangePasswordEvent extends ForgetPasswordEvent {
  final String phone;
  final String password;

  const ChangePasswordEvent({required this.phone, required this.password});

  @override
  List<Object> get props => [phone, password];
}
