part of 'verify_code_bloc.dart';

abstract class VerifyCodeEvent extends Equatable {
  const VerifyCodeEvent();

  @override
  List<Object> get props => [];
}

class CheckVerifyCodeEvent extends VerifyCodeEvent {
  final String token;
  final String verifyCode;

  const CheckVerifyCodeEvent({required this.token, required this.verifyCode});

  @override
  List<Object> get props => [token, verifyCode];
}



class U extends VerifyCodeEvent{





}