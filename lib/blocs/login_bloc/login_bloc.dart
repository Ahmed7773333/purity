import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/login/use_cases/user_login.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final UserLoginUseCase userLoginUseCase;
  LoginBloc({required this.userLoginUseCase}) : super(LoginInitial()) {
    on<LoginEvent>((event, emit) async {
      if (event is CreateLoginEvent) {
        emit(LogingInState());
        final loginToken = await userLoginUseCase(event.phone, event.password);
        loginToken.fold(
          (failure) {
            if (failure is ErrorFailure) {
              emit(ErrorLoginState(message: failure.message));
            } else {
              emit(ErrorLoginState(message: failureToMessage(failure)));
            }
          },
          (token) {
            emit(LoggedInState(token: token));
          },
        );
      }
    });
  }
}
