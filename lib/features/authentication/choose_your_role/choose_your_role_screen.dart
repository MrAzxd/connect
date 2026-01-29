
import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/controllers_models_repositories/controllers/user_controller.dart';
import 'package:freelance_connect_fyp/controllers_models_repositories/repositories/user_repository.dart';
import 'package:freelance_connect_fyp/features/authentication/choose_your_role/role_card_widget.dart';
import 'package:freelance_connect_fyp/navigation_menu.dart';
import 'package:freelance_connect_fyp/utils/constants/colors.dart';
import 'package:freelance_connect_fyp/utils/constants/image_string.dart';
import 'package:freelance_connect_fyp/utils/popups/loaders_sncakbars.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ChooseYourRoleScreen extends StatelessWidget {
  const ChooseYourRoleScreen({super.key});

  Future<void> _selectRole(String role) async {
    try {
      final box = GetStorage();
      final userController = UserController.instance;
      final userRepository = UserRepository.instance;

      // Save role to local storage
      box.write('userRole', role);

      // Update role in Firebase if user is logged in
      if (userController.user.value.id.isNotEmpty) {
        await userRepository.updateSingleField({'Role': role});
        userController.user.value.role = role;
        userController.user.refresh();
      }

      debugPrint("✅ $role role selected and saved");
      
      // Navigate to NavigationMenu
      Get.offAll(() => const NavigationMenu());
      
      TLoaders.successSnackBar(
        title: 'Role Selected',
        message: 'You have selected $role role successfully!',
      );
    } catch (e) {
      debugPrint("❌ Error saving role: $e");
      TLoaders.errorSnackBar(
        title: 'Error',
        message: 'Failed to save role. Please try again.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Select your role to continue"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
          child: Column(
            spacing: 30,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // CLIENT CARD
              RoleCard(
                image: TImages.client,
                title: "Client",
                description: "Post projects, hire freelancers, and manage your tasks easily.",
                color: TColors.green,
                onTap: () => _selectRole('client'),
              ),

              // JOB SEEKER CARD
              RoleCard(
                image: TImages.jobseeker,
                title: "Job Seeker",
                description: "Browse thousands of projects, bid on work, and build your portfolio.",
                color: TColors.black,
                onTap: () => _selectRole('jobseeker'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}