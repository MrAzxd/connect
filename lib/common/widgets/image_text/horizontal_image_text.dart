import 'package:freelance_connect_fyp/common/widgets/image/t_circular_image.dart';

import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';



class THorizontalImageTextScroll extends StatelessWidget {
  const THorizontalImageTextScroll(
      {super.key,
      required this.image,
      required this.title,
      this.backgroundColor = TColors.white,
      this.textColor = TColors.white,
      this.isNetworkImage = true,
      required this.OnTap,});

  final String image, title;
  final Color? backgroundColor;
  final Color? textColor;
  final bool? isNetworkImage;
  final void Function() OnTap;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFucntion.isDarkMode(context);
    return GestureDetector(
      onTap: OnTap,
      child: Padding(
        padding: const EdgeInsets.only(right: TSizes.defaultSpaceBtwItem),
        child: Column(
          children: [
            //circular icon
            TCicluarImage(
              image: image,
              fit: BoxFit.fitWidth,
              padding: TSizes.sm*1.34,
              // isnetworkimage: true,
              backgroundcolor: backgroundColor,
              overlaycolor: dark ?TColors.light : TColors.dark,
              ),


            // Container(
            //   padding: EdgeInsets.all(TSizes.sm),
            //   width: 56,
            //   height: 56,
            //   decoration: BoxDecoration(
            //       color:
            //           backgroundColor ?? (dark ? TColors.black : TColors.white),
            //       borderRadius: BorderRadius.circular(100)),
            //   child: Center(
            //     child: Image.asset(
            //       image,height: 40,width: 40,
            //       // color: dark ? TColors.black : TColors.white,
            //       fit: BoxFit.cover,
            //     ),
            //   ),
            // ),

            const SizedBox(
              height: TSizes.defaultSpaceBtwItem / 2,
            ),
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(color: textColor),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
