import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/utils/device/device_utility.dart';
import 'package:freelance_connect_fyp/utils/helpers/herlper_functions.dart';
import 'package:freelance_connect_fyp/utils/constants/colors.dart';
import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';


class TTabBar extends StatelessWidget implements PreferredSizeWidget {
  const TTabBar({super.key, required this.tabs});

  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFucntion.isDarkMode(context);
    return Material(
      color: dark ? TColors.black : TColors.white,
      child: TabBar(
        tabs: tabs,
        isScrollable: true,
        indicatorColor: TColors.primary,
        labelColor: dark ? TColors.white : TColors.primary,
        unselectedLabelColor: TColors.darkGrey,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(TDeviceUtils.getAppbarHeight());
}
