import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/controllers_models_repositories/controllers/user_controller.dart';
import 'package:freelance_connect_fyp/controllers_models_repositories/repositories/authentication_repository.dart';
import 'package:freelance_connect_fyp/firebase_options.dart';
import 'package:freelance_connect_fyp/my_app.dart';
import 'package:freelance_connect_fyp/utils/helpers/network_manager.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //-- initialized local GetX storage
  await GetStorage.init();

  //-- initialize firebase & Authentication Repository
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
      .then(
          //--- Once firebase intialization is done related to any platform, the AuthenticationRepository decide the state of the app either user loged in or loged out and manage to show which screen first
          (Value) => Get.put(AuthenticationRepository()),);

  // Initialize NetworkManager once for the whole app
  Get.put(NetworkManager());
  Get.put(UserController(), permanent: true);

  //-- Load all the material designs, theme, localization, bindings
  runApp(const MyApp());
}
