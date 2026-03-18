import 'package:double_back_to_close_app/double_back_to_close_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/auth_text_fields.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/core/widgets/mobile/primary_text_buton.dart';
import 'package:purity/core/widgets/mobile/stack_auth_container.dart';
import 'package:purity/core/widgets/mobile/text_checkbox.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/presentation/mobile/forget_password/forget_password_page.dart';
import 'package:purity/presentation/mobile/home_layout.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/signup/signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: DoubleBackToCloseApp(
        snackBar: closeSnackBar(),
        child: BlocProvider(
          create: (context) => injections.inj<LoginBloc>(),
          child: BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) {
              if (state is LoggedInState) {
                Future.delayed(Duration.zero, () async {
                  showSnackbar(context, AppStrings.loginSuccess, true);
                });
                Future.delayed(const Duration(milliseconds: 1000), () async {
                  LocalData.data.cacheUserToken(state.token);
                  LocalData.data.setUserRememberLogin();
                  AppRoutes.moveTo(context, const HomeLayout());
                });
              } else if (state is ErrorLoginState) {
                Future.delayed(Duration.zero, () async {
                  showSnackbar(context,
                      '${AppStrings.loginFail}\n${state.message}', false);
                });
              }
              return Form(
                key: formKey,
                child: StackAuthContainer(
                  headerHeight: 180,
                  titleText: AppStrings.loginTitle,
                  children: [
                    PhoneTextField(phoneController: phoneController),
                    const SizedBox(height: 30),
                    PasswordTextField(passwordController: passwordController),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const RememberMeCheckBox(),
                        PrimaryTextButton(
                          text: AppStrings.passwordForget,
                          onPressed: () {
                            AppRoutes.jumpTo(
                                context, const ForgetPasswordPage());
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    state is LogingInState
                        ? const LoadingWidget(isSmall: true)
                        : PrimaryButton(
                            text: AppStrings.login,
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                final fullPhone =
                                    '+2${phoneController.text.trim()}';
                                BlocProvider.of<LoginBloc>(context).add(
                                  CreateLoginEvent(
                                    phone: fullPhone,
                                    password: passwordController.text,
                                  ),
                                );
                              }
                            },
                          ),
                    const SizedBox(height: 30),
                    PrimaryButton(
                      text: AppStrings.signup,
                      color: AppColors.darkColor,
                      onPressed: () {
                        AppRoutes.jumpTo(context, const SignupPage());
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
