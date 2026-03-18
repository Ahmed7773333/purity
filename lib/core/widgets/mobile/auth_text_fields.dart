import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:purity/core/helper/extensions/validations.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/widgets/mobile/primary_text_field.dart';

class NameTextField extends StatelessWidget {
  const NameTextField({
    Key? key,
    required this.nameController,
    this.hintText,
  }) : super(key: key);

  final TextEditingController nameController;
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    return PrimaryTextField(
      controller: nameController,
      hintText: hintText ?? AppStrings.nameExample,
      labelText: hintText ?? AppStrings.name,
      keyboardType: TextInputType.text,
      validator: (value) => value!.length > 2 ? null : AppStrings.nameValidate,
    );
  }
}

class InviteCodeTextField extends StatelessWidget {
  const InviteCodeTextField({
    Key? key,
    required this.inviteCodeController,
  }) : super(key: key);

  final TextEditingController inviteCodeController;

  @override
  Widget build(BuildContext context) {
    return PrimaryTextField(
      controller: inviteCodeController,
      hintText: AppStrings.inviteCodeExample,
      labelText: AppStrings.inviteCode,
      keyboardType: TextInputType.text,
      validator: (value) {
        return value!.isValidInviteCode()
            ? null
            : AppStrings.inviteCodeValidate;
      },
    );
  }
}

class AddressTextField extends StatelessWidget {
  const AddressTextField({
    Key? key,
    required this.addressController,
  }) : super(key: key);

  final TextEditingController addressController;

  @override
  Widget build(BuildContext context) {
    return PrimaryTextField(
      controller: addressController,
      hintText: AppStrings.addressExample,
      labelText: AppStrings.address,
      keyboardType: TextInputType.text,
      // validator: (value) =>
      //     value!.length > 2 ? null : AppStrings.addressValidate,
    );
  }
}

class PhoneTextField extends StatelessWidget {
  const PhoneTextField({
    Key? key,
    required this.phoneController,
  }) : super(key: key);

  final TextEditingController phoneController;

  @override
  Widget build(BuildContext context) {
    return PrimaryTextField(
      controller: phoneController,
      hintText: '01000000000',
      labelText: AppStrings.phoneNumber,
      keyboardType: TextInputType.phone,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
        LengthLimitingTextInputFormatter(11),
      ],
      validator: (value) {
        return value!.isValidPhone() ? null : AppStrings.phoneValidate;
      },
    );
  }
}

class PasswordTextField extends StatelessWidget {
  const PasswordTextField({
    Key? key,
    required this.passwordController,
  }) : super(key: key);

  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return PrimaryTextField(
      controller: passwordController,
      hintText: AppStrings.passwordExample,
      labelText: AppStrings.password,
      obscureText: true,
      validator: (value) =>
          value!.isValidPassword() ? null : AppStrings.passwordValidate,
    );
  }
}

class ConfirmPasswordTextField extends StatelessWidget {
  const ConfirmPasswordTextField({
    Key? key,
    required this.confirmPasswordController,
    required this.passwordController,
  }) : super(key: key);

  final TextEditingController confirmPasswordController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return PrimaryTextField(
      controller: confirmPasswordController,
      hintText: AppStrings.passwordExample,
      labelText: AppStrings.confirmPassword,
      obscureText: true,
      validator: (value) => value == passwordController.text
          ? null
          : AppStrings.confirmPasswordValidate,
    );
  }
}
