// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/core/utilities/app_routes.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/presentation/mobile/home_layout.dart';
import 'package:purity/presentation/mobile/login/login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  bool loggedIn = false;
  bool isToken = false;
  @override
  void initState() {
    final token = LocalData.data.getUserToken;
    isToken = token != AppStrings.nullValue;

    if (isToken) {
      BlocProvider.of<GetDataBloc>(context).add(GetAllDataEvent(token: token));
    } else {
      BlocProvider.of<GetDataBloc>(context).add(FirstStartAppEvent());
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashBloc(),
      child: BlocBuilder<GetDataBloc, GetDataState>(
        builder: (context, dtatState) {
          if (dtatState is ErrorGetDataState) {
            loggedIn = false;
            BlocProvider.of<SplashBloc>(context).add(InitialSplashEvent());
          } else if (dtatState is LoadedGetDataState) {
            BlocProvider.of<SplashBloc>(context)
                .add(InitialSplashEvent(seconds: 1));
            if (dtatState.success && isToken) {
              loggedIn = true;
            } else {
              loggedIn = false;
            }
          } else if (dtatState is FirstStartAppState) {
            loggedIn = false;
            BlocProvider.of<SplashBloc>(context).add(InitialSplashEvent());
          }
          return BlocListener<SplashBloc, SplashState>(
            listener: (context, state) {
              if (state is SplashFinish) {
                if (loggedIn) {
                  AppRoutes.moveTo(context, const HomeLayout());
                } else {
                  AppRoutes.moveTo(context, const LoginPage());
                }
              }
            },
            child: Scaffold(
              body: Container(
                decoration: const BoxDecoration(
                    //   color: AppColors.primaryColor,

                    image: DecorationImage(
                  image: AssetImage(
                    "assets/images/splash.jpeg",
                  ),
                  fit: BoxFit.fill,
                )),
              ),
            ),
          );
        },
      ),
    );
  }
}
