import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/global/theme/app_theme.dart';
import 'package:movies_app/core/global/theme/theme_cubit.dart';
import 'package:movies_app/core/services/service_locator.dart';
import 'package:movies_app/core/utils/app_string.dart';
import 'package:movies_app/splash.dart';

void main() {
  ServiceLocator().init();
  runApp( BlocProvider(
      create: (_) => ThemeCubit(),
      child: const MyApp(),
    ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
  
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: AppString.appName,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode, 
          home: const SplashView(), 
        );
      },
    );
  }
}
