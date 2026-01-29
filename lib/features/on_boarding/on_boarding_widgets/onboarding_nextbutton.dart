import 'package:freelance_connect_fyp/features/on_boarding/on_boarding_controller.dart';
import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';
import 'package:freelance_connect_fyp/utils/device/device_utility.dart';


class Onbordingnextbutton extends StatelessWidget {
  const Onbordingnextbutton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = THelperFucntion.isDarkMode(context);
    return Positioned(
        right: TSizes.defaultSpace,
        bottom: TDeviceUtils.getButtomNavigationBarHeight(),
        child: ElevatedButton(
          onPressed: () => OnbordController.instance.nextPage(),
          style: ElevatedButton.styleFrom(
              shape: const CircleBorder(),
              backgroundColor: dark ? TColors.primary : Colors.black,),
          child: const Icon(Iconsax.arrow_right_3),
        ),);
  }
}