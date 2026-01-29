import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';


class TProfileMenu extends StatelessWidget {
  const TProfileMenu(
      {super.key,
      this.icons = Iconsax.arrow_right_34,
      required this.onPressed,
      required this.title,
      required this.value,});

  final IconData icons;
  final VoidCallback onPressed;
  final String title, value;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            vertical: TSizes.defaultSpaceBtwItem / 1.5,),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodySmall,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              flex: 5,
              child: Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
                child: Icon(
              icons,
              size: 18,
            ),),
          ],
        ),
      ),
    );
  }
}