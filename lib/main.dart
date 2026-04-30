// ignore_for_file: unused_local_variable

import 'dart:developer' as developer;

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:purity/blocs/get_wheel_products_bloc/get_wheel_products_bloc.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:purity/presentation/mobile/splash/splash_page.dart';
import 'package:purity/core/widgets/mobile/showcaseview.dart';

import 'core/helper/functions/set_visitor.dart';
import 'firebase_options.dart';

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await LocalData.data.init();
  if (LocalData.data.userJson != AppStrings.nullValue) {
    developer.log("User Data: ${LocalData.data.userJson}");
  } else {
    developer.log("No user data found");
  }
  await injections.injectionsInit();

  final FirebaseMessaging fcm = FirebaseMessaging.instance;
  await fcm.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );
  try {
    String? token = await fcm.getToken();
    if (token != null) {
      LocalData.data.cacheDeviceToken(token);
      developer.log("Device Token Fetched & Cached: $token");
    }
  } catch (e) {
    developer.log("Error Fetching Device Token: $e");
  }

  FirebaseMessaging.onMessage.listen((event) {});
  // when click on notification to open app
  FirebaseMessaging.onMessageOpenedApp.listen((event) {});
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    setVisitor();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              injections.inj<GetCartProductsBloc>()
                ..add(GetAllCartProductsEvent(userId: LocalData.data.userId)),
        ),
        BlocProvider(create: (context) => injections.inj<GetDataBloc>()),
        BlocProvider(
          create: (context) => injections.inj<GetWheelProductsBloc>(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale('ar', ''),
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('ar', '')],
        title: 'Purity',
        theme: AppThemes.theme,
        builder: (context, child) =>
            ShowCaseWidget(builder: Builder(builder: (context) => child!)),
        home: const SplashPage(),
      ),
    );
  }
}

class A extends StatelessWidget {
  const A({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(children: [TextFormField()]),
    );
  }
}
