import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/common/widgets/appbar/app_bar.dart';
import 'package:freelance_connect_fyp/common/widgets/image/t_circular_image.dart';
import 'package:freelance_connect_fyp/common/widgets/texts/section_heading.dart';
import 'package:freelance_connect_fyp/controllers_models_repositories/repositories/authentication_repository.dart';
import 'package:freelance_connect_fyp/features/chat/Ai_Chatboat/ai_chat_boat_inner.dart';
import 'package:freelance_connect_fyp/features/personalization/profile/change_name_screen.dart';
import 'package:freelance_connect_fyp/features/personalization/profile/profile_menu.dart';
import 'package:freelance_connect_fyp/utils/constants/image_string.dart';
import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(UserController());
    final controller = UserController.instance;  //return already created instance
    return Scaffold(
      appBar: const  TAppBar(title: Text('Profile'), showbackarrow: true, ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpaceBtwItem),
          child: Column(
            children: [
              //prfile picture
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    //--- user image
                    Obx( (){
                      final networkImage = controller.user.value.profilePicture;
                      // If no profile picture, use a default image or placeholder
                      final image = networkImage.isNotEmpty? networkImage : TImages.user3;

                      //if image uploading show shimmer
                      return controller.imageUploadingloader.value ?
                      TShimmerEffect(width: 80, height: 80, radius: 80,) :
                      TCicluarImage(image: image, width: 80, height: 80, isnetworkimage: networkImage.isNotEmpty,);
                    } ),

                    SizedBox(height: TSizes.defaultSpaceBtwItem),
                    TextButton(onPressed: ()=> controller.uploadUserProfilePicture(),child: Text('Change profile picture')),
                  ],
                ),
              ),


              //Detail
              SizedBox(height: TSizes.defaultSpaceBtwItem / 2,),
              Divider(),
              SizedBox(height: TSizes.defaultSpaceBtwItem,),

              TSectionHeading(title: 'profile Information',showActionButton: false, ),
              SizedBox(  height: TSizes.defaultSpaceBtwItem,),

              TProfileMenu(onPressed: ()=> Get.to( ()=> ChangeNameScreen()), title: 'Name', value: controller.user.value.fullName , ),
              TProfileMenu(onPressed: () {}, title: 'Username',icons: Iconsax.copy, value: controller.user.value.username),
              TProfileMenu(onPressed: () {}, title: 'Email',icons: CupertinoIcons.mail, value: controller.user.value.email),
              TProfileMenu(onPressed: () {}, title: 'Phone Number', value: controller.user.value.phoneNumber),
              TProfileMenu(onPressed: () {}, title: 'Gender', value: 'male'),
              TProfileMenu(onPressed: () {},title: 'Date of brith',value: '10 July 2002'),
              TProfileMenu(onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatBotScreen     ()));

              },title: 'Chat Boat',value: '10 July 2002',),

              SizedBox(height: TSizes.defaultSpaceBtwItem),
              Divider(),
              SizedBox(height: TSizes.defaultSpaceBtwItem,),

      //close Acc Button
       Center(child: TextButton(
                  onPressed: () {
                    controller.deleteAccountWarningPopup();
                  },
                  child: Text('Close Account',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ),

      //Log out Button
       Center(child: TextButton(
                  onPressed: () {
                    AuthenticationRepository.instance.logout();
                  },
                  child: Text('LogOut',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}