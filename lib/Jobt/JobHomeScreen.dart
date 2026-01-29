// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'Job_Model.dart';
// import 'JobPostScreen.dart';
// import 'JobListingScreen.dart';
// import 'SavedJobsScreen.dart';

// class JobHomeScreen extends StatefulWidget {
//   const JobHomeScreen({super.key});

//   @override
//   State<JobHomeScreen> createState() => _JobHomeScreenState();
// }

// class _JobHomeScreenState extends State<JobHomeScreen> {
//   int _currentIndex = 0;
//   final List<Widget> _screens = [
//     const JobListingScreen(),
//     const JobPostScreen(),
//     const SavedJobsScreen(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_currentIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (index) => setState(() => _currentIndex = index),
//         selectedItemColor: Colors.deepPurple,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Jobs'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.post_add),
//             label: 'Post Job',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Saved'),
//         ],
//       ),
//     );
//   }
// }
