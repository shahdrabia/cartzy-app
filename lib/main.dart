import 'dart:developer';

import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/app_section/app_section.dart';
import 'package:cartzy_app/feature/auth/presentation/view/login_screen.dart';
import 'package:cartzy_app/feature/auth/presentation/view/register_screen.dart';
import 'package:cartzy_app/feature/home/data/api/home_api.dart';
import 'package:cartzy_app/feature/home/data/model/response/home_response_model.dart';
import 'package:cartzy_app/feature/onboarding/onboarding_screen.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var result = await HomeApi.instance.getcategory();
  switch (result) {
    case NetworkSuccess<List<HomeResponseModel>>():
      log(result.data.length.toString());

    case NetworkError<List<HomeResponseModel>>():
      log(result.message.toString());
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "User App",
      debugShowCheckedModeBanner: false,
      initialRoute: OnboardingScreen.routeName,
      routes: {
        OnboardingScreen.routeName: (context) => const OnboardingScreen(),
        LoginScreen.routeName: (context) => const LoginScreen(),
        RegisterScreen.routeName: (context) => const RegisterScreen(),
        AppSection.routeName: (context) => const AppSection(),
      },
    );
  }
}
