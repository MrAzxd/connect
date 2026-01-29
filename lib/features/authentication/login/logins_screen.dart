import 'package:freelance_connect_fyp/common/styles/spacing_styles.dart';
import 'package:freelance_connect_fyp/features/authentication/login/login_widgets/login_form.dart';
import 'package:freelance_connect_fyp/utils/barrel_files/utils_barrel.dart';
import 'package:freelance_connect_fyp/utils/constants/image_string.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final dark = THelperFucntion.isDarkMode(context);
    return Scaffold(
        body: SingleChildScrollView(
            child: Padding(
      padding: TSpacingStyle.paddingWithAppbarHeight,

      // since this might repeat again and again we can create them in common in styles or you can call
      //  TSpacingStyle.paddingWithAppbarHeight

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //logo title and subtitle
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(dark ? TImages.Applogo : TImages.Applogo,
                  height: 100,),
              Text(
                TText.loginTitle,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(
                height: TSizes.sm,
              ),
              Text(
                TText.loginsubTitle,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),

          //Calling FORM from login widgets
          LoginForm(),

          // calling devider from commons widgets
          TFormDivider(dividerText: TText.orSignInWith.capitalize!),

          const SizedBox(
            height: TSizes.defaultSpaceBtwItem,
          ),

          // calling footer google and facebook icons from common widgets
          TSocialButton(),
        ],
      ),
    ),),);
  }
}

   
  //  ! warning comment
  // -- this is org
  //* Dark green comments
  //---  this comment is blue
  // imp comment

  //--- SHortcuts of vs codes
  // cntrl+B to open file str
  //cntrl+j to open terminal
  //cntrl+\ to split and to close cntrl+f4
  // cntrl+tab to go on previous file working on
  // alt+arrow to change the position of line
  // cntrl+H to find and replace
  // cntrl+d to duplicate lines