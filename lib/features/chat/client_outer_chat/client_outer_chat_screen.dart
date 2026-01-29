
import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/features/chat/client_inner_chat/client_inner_chat.dart';
import 'package:freelance_connect_fyp/utils/constants/colors.dart';
import 'package:freelance_connect_fyp/utils/constants/image_string.dart';
import 'package:freelance_connect_fyp/utils/constants/sizes.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ClientOuterChatScreen extends StatefulWidget {
  const ClientOuterChatScreen({super.key});

  @override
  State<ClientOuterChatScreen> createState() => _ClientOuterChatScreenState();
}

class _ClientOuterChatScreenState extends State<ClientOuterChatScreen> {
  final List<String> clients = [
    "Lucy",
    "Farnanedes",
    "Klark",
    "Morgan",
    "Developer Chat",
  ];

  List<String> filteredClients = [];
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredClients = List.from(clients);
  }

  void _filterClients(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredClients = List.from(clients);
      } else {
        filteredClients = clients
            .where((client) => client.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chat"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          children: [
            /// -- Search Bar
            TextFormField(
              controller: searchController,
              onChanged: _filterClients,
              decoration: InputDecoration(
                prefixIcon: const Icon(Iconsax.search_normal),
                hintText: 'Search chat..',
                hintStyle: Theme.of(context).textTheme.bodyMedium,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(TSizes.borderRadiusLg),
                  borderSide: BorderSide(color: dark ? TColors.darkGrey : TColors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(TSizes.borderRadiusLg),
                  borderSide: const BorderSide(color: TColors.primary),
                ),
                contentPadding: const EdgeInsets.all(TSizes.md),
                filled: true,
                fillColor: dark ? TColors.black : TColors.white,
              ),
            ),
            SizedBox(height: TSizes.defaultSpace),

            /// -- Chat List
            Expanded(
              child: ListView.separated( // Use separated for better spacing if needed, but builder is fine too
                itemCount: filteredClients.length,
                separatorBuilder: (_, __) =>  SizedBox(height: 8),
                itemBuilder: (context, index) {
                  // Cycle through user images
                   final userImage = [TImages.user1, TImages.user2, TImages.user3][index % 3];

                  return ListTile(
                    tileColor: TColors.primary.withOpacity(0.1),
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      radius: 21,
                      backgroundImage: AssetImage(userImage),
                    ),
                    title: Text(
                      filteredClients[index],
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    subtitle: Text(
                      "Tap to chat",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    trailing: const Icon(Iconsax.arrow_right_3, size: 18, color: TColors.green),
                    onTap: () {
                      // 👉 Navigate to InnerChatScreen on tap
                      Get.to(() => ClientInnerChatScreen(title: filteredClients[index]));
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
