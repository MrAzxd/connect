import 'package:freelance_connect_fyp/common/widgets/image/t_circular_image.dart';
import 'package:freelance_connect_fyp/utils/constants/image_string.dart';
import 'package:freelance_connect_fyp/utils/shimmer/shimmer_effect.dart';
import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';


class TUserProfileTile extends StatelessWidget {
  const TUserProfileTile({super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {

    final controller = UserController.instance;
    final networkImage = controller.user.value.profilePicture;
    // If no profile picture, use a default image or placeholder
    final image = networkImage.isNotEmpty? networkImage : TImages.user3;

    return ListTile(
      leading: 
         //if image uploading show shimmer
         controller.imageUploadingloader.value ?
         TShimmerEffect(width: 60, height: 60, radius: 60,) :
         TCicluarImage(image: image,  isnetworkimage: networkImage.isNotEmpty,),

title: Text(controller.user.value.fullName,style: Theme.of(context).textTheme.bodyMedium!.apply(color: TColors.white),),
subtitle: Text(controller.user.value.email,
style:Theme.of(context).textTheme.bodySmall,),
trailing: IconButton( onPressed: onPressed,icon: Icon(Icons.edit,color: TColors.white,),),

    );
  }
}