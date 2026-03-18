part of 'verify_code_bloc.dart';

abstract class VerifyCodeState extends Equatable {
  const VerifyCodeState();

  @override
  List<Object> get props => [];
}

class VerifyCodeInitial extends VerifyCodeState {}

class LoadingVerifyCodeState extends VerifyCodeState {}
class LoadingVerifyCodeState2 extends VerifyCodeState {}

class SuccessedVerifyCodeState extends VerifyCodeState {}

class FailedVerifyCodeState extends VerifyCodeState {}

class ErrorVerifyCodeState extends VerifyCodeState {
  final String message;
  const ErrorVerifyCodeState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
