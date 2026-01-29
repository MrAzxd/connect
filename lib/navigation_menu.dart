import 'package:freelance_connect_fyp/Jobt/JobPostScreen.dart';
import 'package:freelance_connect_fyp/dummy_screen.dart/dummy_screen.dart';
import 'package:freelance_connect_fyp/features/chat/client_outer_chat/client_outer_chat_screen.dart';
import 'package:freelance_connect_fyp/features/home/freelancer_home/freelancer_home_screen.dart';
import 'package:freelance_connect_fyp/features/personalization/profile/profile_screen.dart';
import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';
import 'package:get_storage/get_storage.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());

    return Scaffold(
      bottomNavigationBar: Obx(
        () => NavigationBar(
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index) => controller.selectedIndex.value = index,
          destinations: controller.getNavigationDestinations(),
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;
  final box = GetStorage();

  // Get user role
  String get userRole => box.read('userRole') ?? '';

  // Get screens based on role
  List<Widget> get screens {
    if (userRole == 'client') {
      return [
        FreelancerHomeScreen(), 
        JobPostScreen(),
        ClientOuterChatScreen(),
        const ProfileScreen(),
      ];
    } else {
      // jobseeker screens
      return [
        FreelancerHomeScreen(),
        JobScreen(),
        ClientOuterChatScreen(),
        const ProfileScreen(),
      ];
  }
  }

  // Get navigation destinations based on role
  List<NavigationDestination> getNavigationDestinations() {
    if (userRole == 'client') {
      return const [
        NavigationDestination(icon: Icon(Iconsax.home), label: "Home"),
        NavigationDestination(icon: Icon(Icons.work_outline), label: "Post Job"),
        NavigationDestination(icon: Icon(Iconsax.message), label: "Chat"),
        NavigationDestination(icon: Icon(Iconsax.user), label: "Profile"),
      ];
    } else {
      // jobseeker navigation
      return const [
        NavigationDestination(icon: Icon(Iconsax.home), label: "Home"),
        NavigationDestination(icon: Icon(Icons.work_outline), label: "Jobs"),
        NavigationDestination(icon: Icon(Iconsax.message), label: "Chat"),
        NavigationDestination(icon: Icon(Iconsax.user), label: "Profile"),
      ];
    }
  }
}

