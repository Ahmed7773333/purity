import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/widgets/mobile/verify_code_text_field.dart';
import 'package:purity/blocs/exports_blocs.dart';

class VerifyCodeLayer extends StatelessWidget {
  const VerifyCodeLayer({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30),
        Text(
          AppStrings.enterverifyCode,
          textAlign: TextAlign.center,
          style: AppThemes.textStyle_1(18),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: 200,
          child: VerifyCodeTextField(
            hintText: '000000',
            keyboardType: TextInputType.number,
            onChanged: (value) {
              if (value.length == 6) {
                BlocProvider.of<ForgetPasswordBloc>(context).add(
                  CheckVerifycodeEvent(
                    token: LocalData.data.token,
                    verifyCode: value,
                  ),
                );
              }
            },
          ),
        ),
      ],
    );
  }
}
