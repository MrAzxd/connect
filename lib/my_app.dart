import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/controllers_models_repositories/repositories/authentication_repository.dart';
import 'package:freelance_connect_fyp/new_splash.dart';
import 'package:freelance_connect_fyp/utils/theme/theme.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    Get.put(AuthenticationRepository());
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Freelance Connect',
        themeMode: ThemeMode.system,
        theme: TAppTheme.lightTheme,
        darkTheme: TAppTheme.darkTheme,
        home: const Scaffold(
            backgroundColor: Colors.transparent,
            body: Center(
                child: CircularProgressIndicator(
              color: Colors.white,
            ),),),

        // home: AuthenticationRepository.instance.screenRedirect(),
        );
  }
}
