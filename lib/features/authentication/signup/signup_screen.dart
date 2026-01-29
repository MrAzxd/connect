import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/common/widgets/form_devider.dart';
import 'package:freelance_connect_fyp/common/widgets/social_button.dart';
import 'package:freelance_connect_fyp/dummy_screen.dart/dummy_screen.dart';
import 'package:freelance_connect_fyp/features/authentication/choose_your_role/choose_your_role_screen.dart';
import 'package:freelance_connect_fyp/features/authentication/signup/singup_widgets/signup_form.dart';
import 'package:freelance_connect_fyp/features/authentication/signup/singup_widgets/signup_terms_condition.dart';
import 'package:freelance_connect_fyp/features/personalization/profile/profile_screen.dart';
import 'package:freelance_connect_fyp/navigation_menu.dart';
import 'package:freelance_connect_fyp/utils/constants/colors.dart';
import 'package:freelance_connect_fyp/utils/constants/text_strings.dart';
import 'package:freelance_connect_fyp/utils/constants/sizes.dart';
import 'package:get/get.dart';

class SignupScreen extends StatelessWidget {
  final String role;
  const SignupScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    // final isdark = THelperFucntion.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
          child: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //TITLE
            Text(
              role == 'client' ? "Sign Up as Client" : "Sign Up as Job Seeker",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(
              height: TSizes.defaultSpaceBtwSection,
            ),

            //-- calling from signup widgets
            SignupForm(role: role),
            SizedBox(
              height: TSizes.defaultSpaceBtwSection,
            ),

            //calling from signup widgets
            SignupTermsCondition(),

            SizedBox(
              height: TSizes.defaultSpaceBtwSection,
            ),

            SizedBox(
              height: TSizes.defaultSpaceBtwSection,
            ),

            //CALLING DEVIDER AND SOCIAL BUTTONS FROM COMMONS/WIDGETS
            TFormDivider(dividerText: TText.orSignUpWith),
            SizedBox(
              height: TSizes.defaultSpaceBtwSection,
            ),
            TSocialButton(),

            //-- Skip Button
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  // Navigator.push(context, MaterialPageRoute(builder: (context)=> NavigationMenu()));
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ChooseYourRoleScreen(),),);
                },
                child: Text(
                  "Skip",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),),
    );
  }
}
