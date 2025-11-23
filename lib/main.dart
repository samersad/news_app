import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:news_app/home/home_screen.dart';
import 'package:news_app/model/SourceResponse.dart';
import 'package:news_app/provider/theme_provider.dart';
import 'package:news_app/utils/app_routes.dart';
import 'package:news_app/utils/app_theme.dart';
import 'package:provider/provider.dart';

import 'api/my_bloc_observer.dart';
import 'package:path_provider/path_provider.dart';

import 'di/di_injectable.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  final Directory appDocumentsDir = await getApplicationDocumentsDirectory();
  Hive.init(appDocumentsDir.path);
  Hive.registerAdapter(SourceResponseAdapter());
  Hive.registerAdapter(SourceAdapter());
  configureDependencies();

  runApp(  MultiProvider(
      providers: [
    ChangeNotifierProvider(create: (context) => ThemeProvider(),)
  ],
      child: MyApp()));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

// This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<ThemeProvider>(context);

    return MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.homeRouteName,
        routes: {
          AppRoutes.homeRouteName:(context)=>HomeScreen(),
        },
    theme: AppTheme.lightTheme,
    darkTheme: AppTheme.darkTheme,
    themeMode: themeProvider.appTheme,
    );
  }
}
