import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/signup/use_cases/user_signup.dart';

part 'signup_event.dart';
part 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final UserSignupUseCase userSignupUseCase;
  SignupBloc({required this.userSignupUseCase}) : super(SignupInitial()) {
    on<SignupEvent>((event, emit) async {
      if (event is CreateSignupEvent) {
        emit(SigningUpState());
        final signupToken = await userSignupUseCase(
            event.name, event.phone, event.password, event.inviteCode);
        signupToken.fold(
          (failure) {
            if (failure is ErrorFailure) {
              emit(ErrorSignupState(message: failure.message));
            } else {
              emit(ErrorSignupState(message: failureToMessage(failure)));
            }
          },
          (token) {
            emit(SignedUpState(token: token));
          },
        );
      }
    });
  }
}
