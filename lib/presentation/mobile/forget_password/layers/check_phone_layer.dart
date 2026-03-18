import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/widgets/mobile/auth_text_fields.dart';
import 'package:purity/core/widgets/mobile/primary_buton.dart';
import 'package:purity/blocs/exports_blocs.dart';

class CheckPhoneLayer extends StatelessWidget {
  const CheckPhoneLayer({
    Key? key,
    required this.formKey,
    required this.phoneController,
  }) : super(key: key);

  final GlobalKey<FormState> formKey;
  final TextEditingController phoneController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // const Text(
        //   AppStrings.enterPhoneNumber,
        //   textAlign: TextAlign.center,
        //   style: AppThemes.textStyle_3,
        // ),
        const SizedBox(height: 40),
        Form(
          key: formKey,
          child: PhoneTextField(phoneController: phoneController),
        ),
        const SizedBox(height: 50),
        PrimaryButton(
          text: AppStrings.continueNext,
          onPressed: () {
            if (formKey.currentState!.validate()) {
              BlocProvider.of<ForgetPasswordBloc>(context).add(
                CheckPhoneNumberEvent(phone: phoneController.text),
              );
            }
          },
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
