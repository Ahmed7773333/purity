import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/extensions/context_size.dart';
import 'package:purity/core/helper/functions/show_snackbar.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/verify_code_text_field.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:purity/presentation/mobile/home_layout.dart';
import 'package:purity/blocs/exports_blocs.dart';

class VerifyCodePage extends StatelessWidget {
  const VerifyCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => injections.inj<VerifyCodeBloc>(),
      child: Scaffold(
        body: BlocBuilder<VerifyCodeBloc, VerifyCodeState>(
          builder: (context, state) {
            if (state is SuccessedVerifyCodeState) {
              Future.delayed(Duration.zero, () async {
                showSnackbar(context, AppStrings.verifyCodeSuccess, true);
                LocalData.data.setUserRememberLogin();
                AppRoutes.moveTo(context, const HomeLayout());
              });
            } else if (state is FailedVerifyCodeState) {
              Future.delayed(Duration.zero, () async {
                showSnackbar(context, AppStrings.verifyCodeFailed, false);
              });
            } else if (state is ErrorVerifyCodeState) {
              Future.delayed(Duration.zero, () async {
                showSnackbar(context,
                    '${AppStrings.signupFail}\n${state.message}', false);
              });
            }
            return SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    width: context.width,
                    child: Image.asset(
                      'assets/images/verify-code-sent.png',
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 30),
                        Text(
                          AppStrings.enterverifyCode,
                          textAlign: TextAlign.center,
                          style: AppThemes.textStyle_1(20),
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: 200,
                          child: VerifyCodeTextField(
                            hintText: '000000',
                            keyboardType: TextInputType.number,
                            onChanged: (value) {
                              if (value.length == 6) {
                                BlocProvider.of<VerifyCodeBloc>(context).add(
                                  CheckVerifyCodeEvent(
                                    token: LocalData.data.token,
                                    verifyCode: value,
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 30),
                        Text(
                          '${AppStrings.verifyCodeSentTo}\n${LocalData.data.phone}',
                          textAlign: TextAlign.center,
                          textDirection: AppThemes.textDirection,
                          style: AppThemes.textStyle_1(20),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
