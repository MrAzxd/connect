import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/utils/device/device_utility.dart';
import 'package:freelance_connect_fyp/utils/shimmer/shimmer_effect.dart';
import 'package:shimmer/shimmer.dart';
import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';


class TSearchContainer extends StatelessWidget {
  const TSearchContainer( {super.key,
      this.icon,
      this.showbackground = true,
      this.showborder = true,
      this.padding = const EdgeInsets.symmetric(horizontal: TSizes.defaultSpace),
      required this.text,});
      
  final String text;
  final IconData? icon;
  final bool showbackground, showborder;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFucntion.isDarkMode(context);
    return Padding(
        padding: padding,
        child: Container(
          width: TDeviceUtils.getScreenWidth(),
          padding: EdgeInsets.all(TSizes.md),
          decoration: BoxDecoration(
color: showbackground ? dark ? TColors.dark: TColors.white: Colors.transparent,
              borderRadius: BorderRadius.circular(TSizes.defaultSpaceBtwItem),
              border: showborder ? Border.all(color: TColors.grey) : null,),
          child: Row(
            children: [
              Icon(
                Iconsax.search_normal,
                color: TColors.darkGrey,
              ),
              const SizedBox(
                width: TSizes.defaultSpaceBtwItem,
              ),
              Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),);
  }
}
