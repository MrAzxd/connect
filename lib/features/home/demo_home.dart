//-- In this folder azad have to add all his work
//all related in this folder
import 'package:flutter/material.dart';

class ThemeShowcaseScreen extends StatefulWidget {
  const ThemeShowcaseScreen({super.key});

  @override
  State<ThemeShowcaseScreen> createState() => _ThemeShowcaseScreenState();
}

class _ThemeShowcaseScreenState extends State<ThemeShowcaseScreen> {
  bool isChecked = false;
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Theme Showcase"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Text Styles
            Text("Title Large", style: textTheme.titleLarge),
            Text("Title Medium", style: textTheme.titleMedium),
            Text("Title Small", style: textTheme.titleSmall),
            const SizedBox(height: 12),
            Text("Body Large", style: textTheme.bodyLarge),
            Text("Body Medium", style: textTheme.bodyMedium),
            Text("Body Small", style: textTheme.bodySmall),
            Text("Display Small", style: textTheme.displaySmall),
            const SizedBox(height: 24),

            // TextFormField
            TextFormField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Your Name",
                hintText: "Enter name",
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 24),

            // Buttons
            ElevatedButton(
              onPressed: () {},
              child: const Text("Elevated Button"),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {},
              child: const Text("Outlined Button"),
            ),
            const SizedBox(height: 12),
            IconButton(
              icon: const Icon(Icons.favorite_border),
              onPressed: () {},
            ),
            const SizedBox(height: 24),

            // Checkbox
            CheckboxListTile(
              value: isChecked,
              onChanged: (val) {
                setState(() {
                  isChecked = val!;
                });
              },
              title:  Text("Accept Terms & Conditions", style: Theme.of(context).textTheme.bodyMedium,),
            ),
          ],
        ),
      ),
    );
  }
}
