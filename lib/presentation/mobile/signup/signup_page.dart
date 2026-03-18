import 'package:double_back_to_close_app/double_back_to_close_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/auth_text_fields.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/core/widgets/mobile/stack_auth_container.dart';
import 'package:purity/core/widgets/mobile/text_checkbox.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/presentation/mobile/login/login_page.dart';
import 'package:purity/presentation/mobile/verify_code/verify_code_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController inviteCodeController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: DoubleBackToCloseApp(
        snackBar: closeSnackBar(),
        child: BlocProvider(
          create: (context) => injections.inj<SignupBloc>(),
          child: BlocBuilder<SignupBloc, SignupState>(
            builder: (context, state) {
              if (state is SignedUpState) {
                Future.delayed(Duration.zero, () async {
                  // showSnackbar(context, AppStrings.signupSuccess, true);
                });
                Future.delayed(const Duration(milliseconds: 1000), () async {
                  LocalData.data.cacheUserToken(state.token);
                  AppRoutes.jumpTo(context, const VerifyCodePage());
                });
              } else if (state is ErrorSignupState) {
                Future.delayed(Duration.zero, () async {
                  showSnackbar(context,
                      '${AppStrings.signupFail}\n${state.message}', false);
                });
              }
              return Form(
                key: formKey,
                child: StackAuthContainer(
                  headerHeight: 140,
                  titleText: AppStrings.signupTitle,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: NameTextField(
                            nameController: lastNameController,
                            hintText: 'الاسم الثاني',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: NameTextField(
                            nameController: firstNameController,
                            hintText: 'الاسم الاول',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    PhoneTextField(phoneController: phoneController),
                    const SizedBox(height: 30),
                    PasswordTextField(passwordController: passwordController),
                    const SizedBox(height: 20),
                    ConfirmPasswordTextField(
                      confirmPasswordController: confirmPasswordController,
                      passwordController: passwordController,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(flex: 2, child: RememberMeCheckBox()),
                        const SizedBox(width: 20),
                        Expanded(
                          flex: 4,
                          child: InviteCodeTextField(
                            inviteCodeController: inviteCodeController,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    state is SigningUpState
                        ? const LoadingWidget(isSmall: true)
                        : PrimaryButton(
                            text: AppStrings.signup,
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                final fullPhone =
                                    '+2${phoneController.text.trim()}';
                                LocalData.data.cacheUserPhone(fullPhone);
                                BlocProvider.of<SignupBloc>(context).add(
                                  CreateSignupEvent(
                                    name:
                                        '${firstNameController.text.trim()} ${lastNameController.text.trim()}',
                                    phone: fullPhone,
                                    password: passwordController.text,
                                    inviteCode: inviteCodeController.text,
                                  ),
                                );
                              }
                            },
                          ),
                    const SizedBox(height: 30),
                    PrimaryButton(
                      text: AppStrings.login,
                      color: AppColors.darkColor,
                      onPressed: () {
                        AppRoutes.moveTo(context, const LoginPage());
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
