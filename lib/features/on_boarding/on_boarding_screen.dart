import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/features/on_boarding/on_boarding_controller.dart';
import 'package:freelance_connect_fyp/features/on_boarding/on_boarding_widgets/onboarding_dot_navigation.dart';
import 'package:freelance_connect_fyp/features/on_boarding/on_boarding_widgets/onboarding_nextbutton.dart';
import 'package:freelance_connect_fyp/features/on_boarding/on_boarding_widgets/onboarding_skip.dart';
import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';
import 'package:freelance_connect_fyp/utils/constants/image_string.dart';
import 'package:lottie/lottie.dart';
          //anim1 with bg, anim7, anim8, anim9,12

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnbordController());

    return Scaffold(
        body: Stack(
      children: [

        ///horizontal scrollable pages
        PageView(
          controller: controller.pageController,
          children:  const  [
            OnBoardingPage(
                image: TImages.anim1,
                title: TText.onBoardingTitle1,
                subtitle: TText.onBoardingSubtitle1,),
            OnBoardingPage(
                image: TImages.anim2,
                title: TText.onBoardingTitle2,
                subtitle: TText.onBoardingSubtitle2,),
            OnBoardingPage(
                image: TImages.anim3,
                title: TText.onBoardingTitle3,
                subtitle: TText.onBoardingSubtitle3,),
   
          ],
        ),

//Functions calling from widgets folder from onboarding_widgets
        const Skip(),
        // Dot navigation
        const Onbordindotnavigation(),
        // Next button
        const Onbordingnextbutton( ),
        
      ],
      
    ),);
  }
}





class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage(
      {super.key,
      required this.image,
      required this.title,
      required this.subtitle,
      });

  final String image, title, subtitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(TSizes.defaultSpace),
      child: Column(
        children: [
          Lottie.asset(
              image,
              width: THelperFucntion.screenWidth() * 0.95,
              height: THelperFucntion.screenHeight() * 0.6,
              ),

          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          
         const  SizedBox( height: TSizes.defaultSpaceBtwItem, ),

          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),

        ],
      ),
    );
  }
}
