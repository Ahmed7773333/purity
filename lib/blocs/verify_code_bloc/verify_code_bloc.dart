import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/verify_code/use_cases/verify_code.dart';

part 'verify_code_event.dart';
part 'verify_code_state.dart';

class VerifyCodeBloc extends Bloc<VerifyCodeEvent, VerifyCodeState> {
  final VerifyCodeUseCase verifyCodeUseCase;
  VerifyCodeBloc({required this.verifyCodeUseCase})
      : super(VerifyCodeInitial()) {
    on<VerifyCodeEvent>((event, emit) async {
      if (event is CheckVerifyCodeEvent) {
        emit(LoadingVerifyCodeState());
        final verifyCodeToken =
            await verifyCodeUseCase(event.token, event.verifyCode);
        verifyCodeToken.fold(
          (failure) {
            emit(ErrorVerifyCodeState(message: failureToMessage(failure)));
          },
          (isVerified) {
            isVerified
                ? emit(SuccessedVerifyCodeState())
                : emit(FailedVerifyCodeState());
          },
        );
      }



    });


  }
}
