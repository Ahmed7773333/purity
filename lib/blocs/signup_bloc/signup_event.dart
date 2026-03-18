part of 'signup_bloc.dart';

abstract class SignupEvent extends Equatable {
  const SignupEvent();

  @override
  List<Object> get props => [];
}

class CreateSignupEvent extends SignupEvent {
  final String name;
  final String phone;
  final String password;
  final String inviteCode;

  const CreateSignupEvent({
    required this.name,
    required this.phone,
    required this.password,
    required this.inviteCode,
  });
  @override
  List<Object> get props => [name, phone, password];
}
