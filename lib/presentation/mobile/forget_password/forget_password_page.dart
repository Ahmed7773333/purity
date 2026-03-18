import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/core/widgets/mobile/stack_auth_container.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/presentation/mobile/forget_password/layers/check_phone_layer.dart';
import 'package:purity/presentation/mobile/forget_password/layers/reset_password_layer.dart';
import 'package:purity/presentation/mobile/forget_password/layers/verify_code_layer.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/presentation/mobile/login/login_page.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => injections.inj<ForgetPasswordBloc>(),
      child: Scaffold(
        body: StackAuthContainer(
          titleText: 'نسيت كلمة المرور ولايهمك',
          headerHeight: 150,
          headerWidget: SizedBox(
            width: 100,
            height: 120,
            child: AspectRatio(
              aspectRatio: 1,
              child: Image.asset(
                'assets/images/forget passowrd.png',
                alignment: Alignment.topCenter,
                fit: BoxFit.cover,
              ),
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: BlocBuilder<ForgetPasswordBloc, ForgetPasswordState>(
                builder: (context, state) {
                  if (state is ForgetPasswordInitial) {
                    return CheckPhoneLayer(
                      formKey: formKey,
                      phoneController: phoneController,
                    );
                  } else if (state is LoadingForgetPasswordState) {
                    LocalData.data.showSnackbarOnly = true;
                    return const LoadingWidget(isSmall: true);
                  } else if (state is TruePhoneState) {
                    Future.delayed(Duration.zero, () async {
                      showSnackbar(context, AppStrings.checkPhoneDone, true,
                          isControll: true);
                      LocalData.data
                          .cacheUserPhone(phoneController.text.trim());
                    });
                    return const VerifyCodeLayer();
                  } else if (state is FalsePhoneState) {
                    Future.delayed(Duration.zero, () async {
                      showSnackbar(context, AppStrings.checkPhone, false,
                          isControll: true);
                    });
                  } else if (state is TrueVerifyCodeState) {
                    Future.delayed(Duration.zero, () async {
                      showSnackbar(context, AppStrings.verifyCodeSuccess, true,
                          isControll: true);
                    });
                    return ResetPasswordLayer(
                      formKey: formKey,
                      passwordController: passwordController,
                      confirmPasswordController: confirmPasswordController,
                    );
                  } else if (state is TrueVerifyCodeState) {
                    Future.delayed(Duration.zero, () async {
                      showSnackbar(context, AppStrings.verifyCodeFailed, false,
                          isControll: true);
                    });
                  } else if (state is DoneResetPasswordState) {
                    Future.delayed(Duration.zero, () async {
                      showSnackbar(context, AppStrings.resetPasswordDone, true,
                          isControll: true);
                      AppRoutes.moveTo(context, const LoginPage());
                    });
                  } else if (state is FaildResetPasswordState) {
                    Future.delayed(Duration.zero, () async {
                      showSnackbar(
                          context, AppStrings.resetPasswordFailed, false,
                          isControll: true);
                    });
                  } else if (state is ErrorForgetPasswordState) {
                    Future.delayed(Duration.zero, () async {
                      showSnackbar(context, state.message, false,
                          isControll: true);
                    });
                  }
                  return CheckPhoneLayer(
                    formKey: formKey,
                    phoneController: phoneController,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
