import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/check_phone/use_cases/check_phone.dart';
import 'package:purity/domain/reset_password/use_cases/reset_password.dart';
import 'package:purity/domain/verify_code/use_cases/verify_code.dart';

part 'forget_password_event.dart';
part 'forget_password_state.dart';

class ForgetPasswordBloc
    extends Bloc<ForgetPasswordEvent, ForgetPasswordState> {
  final CheckPhoneUseCase checkPhoneUseCase;
  final VerifyCodeUseCase verifyCodeUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;
  ForgetPasswordBloc({
    required this.checkPhoneUseCase,
    required this.verifyCodeUseCase,
    required this.resetPasswordUseCase,
  }) : super(ForgetPasswordInitial()) {
    on<ForgetPasswordEvent>((event, emit) async {
      if (event is CheckPhoneNumberEvent) {
        emit(LoadingForgetPasswordState());
        final loginToken = await checkPhoneUseCase(event.phone);
        loginToken.fold(
          (failure) {
            if (failure is ErrorFailure) {
              emit(ErrorForgetPasswordState(message: failure.message));
            } else {
              emit(
                  ErrorForgetPasswordState(message: failureToMessage(failure)));
            }
          },
          (token) {
            emit(TruePhoneState(token: token));
          },
        );
      } else if (event is CheckVerifycodeEvent) {
        emit(LoadingForgetPasswordState());
        final verifyCodeToken =
            await verifyCodeUseCase(event.token, event.verifyCode);
        verifyCodeToken.fold(
          (failure) {
            emit(ErrorForgetPasswordState(message: failureToMessage(failure)));
          },
          (isVerified) {
            isVerified
                ? emit(TrueVerifyCodeState())
                : emit(FalseVerifyCodeState());
          },
        );
      } else if (event is ChangePasswordEvent) {
        emit(LoadingForgetPasswordState());
        final loginToken =
            await resetPasswordUseCase(event.phone, event.password);
        loginToken.fold(
          (failure) {
            emit(ErrorForgetPasswordState(message: failureToMessage(failure)));
          },
          (token) {
            emit(DoneResetPasswordState(token: token));
          },
        );
      } else if (event is ChangePasswordEvent) {
        emit(LoadingForgetPasswordState());
      }
    });
  }
}
