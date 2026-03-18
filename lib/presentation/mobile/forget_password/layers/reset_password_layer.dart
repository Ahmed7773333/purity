import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/auth_text_fields.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/blocs/exports_blocs.dart';

class ResetPasswordLayer extends StatelessWidget {
  const ResetPasswordLayer({
    Key? key,
    required this.formKey,
    required this.passwordController,
    required this.confirmPasswordController,
  }) : super(key: key);

  final GlobalKey<FormState> formKey;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30),
        Text(
          AppStrings.enterPhoneNumber,
          textAlign: TextAlign.center,
          style: AppThemes.textStyle_1(20),
        ),
        const SizedBox(height: 20),
        Form(
          key: formKey,
          child: Column(
            children: [
              PasswordTextField(passwordController: passwordController),
              const SizedBox(height: 20),
              ConfirmPasswordTextField(
                confirmPasswordController: confirmPasswordController,
                passwordController: passwordController,
              ),
            ],
          ),
        ),
        const SizedBox(height: 50),
        PrimaryButton(
          text: AppStrings.verify,
          onPressed: () {
            if (formKey.currentState!.validate()) {
              BlocProvider.of<ForgetPasswordBloc>(context).add(
                ChangePasswordEvent(
                  phone: LocalData.data.phone,
                  password: passwordController.text,
                ),
              );
            }
          },
        ),
      ],
    );
  }
}
