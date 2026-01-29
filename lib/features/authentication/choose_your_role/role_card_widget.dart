import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/utils/constants/colors.dart';
import 'package:freelance_connect_fyp/utils/helpers/herlper_functions.dart';

class RoleCard extends StatelessWidget {
  final String image;
  final String title;
  final String description; // Added description for richer design
  final Color color;
  final VoidCallback onTap;

  const RoleCard({super.key, 
    required this.image,
    required this.title,
    required this.description,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = THelperFucntion.isDarkMode(context);

    return Material(
      elevation: 8.0, 
      color: isDark? TColors.dark : TColors.black,
      borderRadius: BorderRadius.circular(20), 
      shadowColor: color.withOpacity(0.2), 
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 34), 
          decoration: BoxDecoration(
            border: Border.all(color: color.withOpacity(0.1), width: 1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            spacing: 14,
            children: [
              // Role Image
              Image.asset( image,height: 100,  ),

              // Role Title 
              Text(title,style: textTheme.bodyLarge),
              const SizedBox(height: 8),

              // Role Description
              Text( description, textAlign: TextAlign.center,  style: textTheme.bodyMedium   ),
            ],
          ),
        ),
      ),
    );
  }
}
