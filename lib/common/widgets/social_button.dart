import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';
import 'package:freelance_connect_fyp/utils/constants/image_string.dart';
import 'package:get/get.dart';

//footer google and facebook icons
class TSocialButton extends StatelessWidget {
  const TSocialButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return   Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        //GOOGLE
        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 102, 102, 102).withOpacity(0.5),
            borderRadius: BorderRadius.circular(20),
          ),
          child: IconButton(
            onPressed: ()=>controller.googleSignIn(),
            icon: Image.asset(TImages.googlelogo, height: TSizes.iconMd,),),
          // Image.asset(TImages.googlelogo, height: 40,),
        ),
        const SizedBox(width: TSizes.defaultSpaceBtwItem,),
    
          //FB
        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 102, 102, 102).withOpacity(0.5),
            borderRadius: BorderRadius.circular(20),
          ),
           child: IconButton(
            onPressed: (){},
            icon: Image.asset(TImages.facebooklogo, height: TSizes.iconMd,),),
          //  Image.asset(TImages.facebooklogo, height: 42,),
        ),
      ],
    );


  }
}