import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freelance_connect_fyp/controllers_models_repositories/models/user_model.dart';
import 'package:freelance_connect_fyp/controllers_models_repositories/repositories/authentication_repository.dart';
import 'package:freelance_connect_fyp/controllers_models_repositories/repositories/user_repository.dart';

import 'package:freelance_connect_fyp/navigation_menu.dart';
import 'package:freelance_connect_fyp/utils/constants/image_string.dart';
import 'package:freelance_connect_fyp/utils/popups/full_screen_loader.dart';
import 'package:freelance_connect_fyp/utils/popups/loaders_sncakbars.dart';
import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';
import 'package:get_storage/get_storage.dart';

// class SignupController extends GetxController {
//   static SignupController get instance => Get.find();

//   //-- Variables
//   final email = TextEditingController();
//   final lastName = TextEditingController();
//   final userName = TextEditingController();
//   final password = TextEditingController();
//   final firstName = TextEditingController();
//   final phoneNumber = TextEditingController();
//   GlobalKey<FormState> signupFormKey = GlobalKey<FormState>(); //! check notes

//   final hidePassword = true.obs;
//   final privacyPolicy = true.obs;

//   // -- SIGNUP
//   void signup() async {
//     try {
//       //-- Start Loading
//       TFullScreenLaoder.openLoadingDialog('We are processing your information', TImages.loading);

//       //-- Check Internet Connectivity
//       final isConnected = await NetworkManager.instance.isConnected();
//       if(!isConnected){
//         debugPrint('No Internet');
//         TFullScreenLaoder.stopLoading();

//         return;
//       }

//       //-- Form Validation
//       if(!signupFormKey.currentState!.validate()){
//         debugPrint('No validation');
//         TFullScreenLaoder.stopLoading();
//         return;
//       }

//       //-- Privacy Policy Check
//       if(!privacyPolicy.value){
//         TLoaders.warningSnackBar(
//           title: 'Accept Privacy Policy',
//           message: 'In order to create account read and accept privacy policy');
//           debugPrint('No Privacy');
//           TFullScreenLaoder.stopLoading();
//           return;
//       }

//   //-- Register user in the Firebase Authentication & Save user data in the Firebase
//   final userCredential = await AuthenticationRepository.instance.registerWithEmailAndPassword(email.text.trim(), password.text.trim());

//   //--  Save Authenticated user data in the Firebase Firestore
//   final newUser = UserModel(
//   id: userCredential.user!.uid,
//   firstName: firstName.text.trim(),
//   lastName: lastName.text.trim(),
//   username: userName.text.trim(),
//   email: email.text.trim(),
//   phoneNumber: phoneNumber.text.trim(),
//   profilePicture: '', // Replace with actual profile picture URL
//   );

//   final userRepository = Get.put(UserRepository());
//   await userRepository.saveUserRecord(newUser);

//   //-- Remove Loader
//   TFullScreenLaoder.stopLoading();

//   //-- Show Success Message
//   TLoaders.successSnackBar(title: "Congratulations!", message: "Your account has been created! Verify your email to continue.");

//   //--  Move to Verify Email Screen
//   Get.to(()=> const VerifyEmailScreen(email: 'email',));

//   } catch (e) {

//   //-- Remove Loader
//   TFullScreenLaoder.stopLoading();

//   //-- Show some Generic Error to the user
//   TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());

//     }
//   }
// }

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  //-- Variables
  final email = TextEditingController();
  final lastName = TextEditingController();
  final userName = TextEditingController();
  final password = TextEditingController();
  final firstName = TextEditingController();
  final phoneNumber = TextEditingController();
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  final hidePassword = true.obs;
  final privacyPolicy = true.obs;

  // -- SIGNUP
  void signup(String role) async {
    try {
      //-- Start Loading
      TFullScreenLaoder.openLoadingDialog(
          'We are processing your information', TImages.loading,);

      //-- Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        debugPrint('No Internet');
        TFullScreenLaoder.stopLoading();
        return;
      }

      //-- Form Validation
      if (!signupFormKey.currentState!.validate()) {
        debugPrint('No validation');
        TFullScreenLaoder.stopLoading();
        return;
      }

      //-- Privacy Policy Check
      if (!privacyPolicy.value) {
        TLoaders.warningSnackBar(
            title: 'Accept Privacy Policy',
            message:
                'In order to create account read and accept privacy policy',);
        debugPrint('No Privacy');
        TFullScreenLaoder.stopLoading();
        return;
      }

      //-- Register user in the Firebase Authentication
      debugPrint(
          'Attempting to register user with email: ${email.text.trim()}',);
      final userCredential = await AuthenticationRepository.instance
          .registerWithEmailAndPassword(
              email.text.trim(), password.text.trim(),);
      debugPrint(
          'User registered successfully in Auth: ${userCredential.user?.uid}',);

      //-- Save Authenticated user data in the Firebase Firestore
      final newUser = UserModel(
        id: userCredential.user!.uid,
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        username: userName.text.trim(),
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: '',
        role: role,
      );

      final userRepository = Get.put(UserRepository());
      debugPrint('Saving user to Firestore...');

      try {
        await userRepository.saveUserRecord(newUser);
        debugPrint('User saved to Firestore');

        //-- Save User Role Locally for Session Persistence
        final deviceStorage = GetStorage();
        deviceStorage.write('userRole', role);
      } catch (firestoreError) {
        // Rollback: Delete the Auth user since DB save failed
        debugPrint(
            'Firestore save failed: $firestoreError. Rolling back Auth.',);
        await userCredential.user?.delete();
        throw 'Failed to save user data: $firestoreError';
      }

      //-- Remove Loader
      TFullScreenLaoder.stopLoading();

      //-- Show Success Message
      TLoaders.successSnackBar(
          title: "Congratulations!", message: "Your account has been created!",);

      //-- Move to Navigation Menu
      Get.offAll(() => const NavigationMenu());
    } catch (e) {
      //-- Remove Loader
      TFullScreenLaoder.stopLoading();

      //-- Show some Generic Error to the user
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}

// ==================== 8. HELPER METHOD TO GET USER ROLE ====================
// Create a new file: lib/utils/helpers/role_helper.dart

class RoleHelper {
  static final box = GetStorage();

  static String getUserRole() {
    return box.read('userRole') ?? '';
  }

  static bool isClient() {
    return getUserRole() == 'client';
  }

  static bool isJobSeeker() {
    return getUserRole() == 'jobSeeker';
  }

  static void clearRole() {
    box.remove('userRole');
  }
}
