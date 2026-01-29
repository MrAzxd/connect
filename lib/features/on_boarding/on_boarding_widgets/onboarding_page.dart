import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';


class OnBordingPage extends StatelessWidget {
  const OnBordingPage({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
  });
  final String image, title, subTitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(TSizes.defaultSpace),
      child: Column(
        children: [
          Image(
              width: THelperFucntion.screenWidth() * 0.8,
              height: THelperFucntion.screenHeight() * 0.6,
              image: AssetImage(image),),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
         const  SizedBox(   height: TSizes.defaultSpaceBtwItem,   ),
         
          Text(
            subTitle,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}