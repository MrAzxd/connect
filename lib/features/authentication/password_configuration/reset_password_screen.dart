import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/controllers_models_repositories/controllers/forget_password_controller.dart';
import 'package:freelance_connect_fyp/features/authentication/login/logins_screen.dart';
import 'package:freelance_connect_fyp/utils/constants/image_string.dart';
import 'package:freelance_connect_fyp/utils/constants/sizes.dart';
import 'package:freelance_connect_fyp/utils/constants/text_strings.dart';
import 'package:freelance_connect_fyp/utils/helpers/herlper_functions.dart';
import 'package:get/get.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [IconButton(onPressed: ()=> Get.back, icon: const Icon(CupertinoIcons.clear))],
      ),
    
    body: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          children: [
        
        //Image
        Image.asset(TImages.emaildeliver,
        width: THelperFucntion.screenWidth()*0.6, height: THelperFucntion.screenHeight()*0.3,),
        const SizedBox(height: TSizes.defaultSpaceBtwSection,),
        
        // Title & Subtitle
        Text( TText.changeYourPasswordTitle, style: Theme.of(context).textTheme.bodyLarge, textAlign: TextAlign.center, ),
        const SizedBox( height: TSizes.defaultSpaceBtwItem,),
        
        Text( TText.changeYourPasswordSubTitle,style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center,),
        const SizedBox(height: TSizes.defaultSpaceBtwSection,),
        
        //Done Button
        SizedBox(width: double.infinity, child: ElevatedButton(
        onPressed: ()=> Get.offAll( ()=> LoginScreen()),
        child: const Text(TText.done),),),
        
         const SizedBox(height: TSizes.defaultSpaceBtwItem,),
        
        //Resend Email Button
        SizedBox(width: double.infinity, child: OutlinedButton(
        onPressed: ()=> ForgetPasswordController.instance.resendPasswordResetEmail(email),
        child: const Text(TText.resendEmail),),),
        
          
        
        
        
        
        
          ],
        ),
      ),
    ),




    );
  }
}




// //temp login screen
// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
//       appBar: AppBar(title: const Text("Temp Login"),),
//     );
//   }
// }