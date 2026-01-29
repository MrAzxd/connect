// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:freelance_connect_fyp/controllers_models_repositories/models/shop_category_model.dart';
// import 'package:freelance_connect_fyp/utils/exceptions/firebase_exceptions.dart';
// import 'package:freelance_connect_fyp/utils/exceptions/platform_exceptions.dart';
// import 'package:get/get.dart';


// //-- repository function is to only deal with backend which is firebase
// //-- controller function is to deal b/w UI & backend : show loaders and others

// class CategoryRepository extends GetxController {
//   static CategoryRepository get instance => Get.find();

//   // Variables
//   final _db = FirebaseFirestore.instance;

//   // Get all categories
//   Future<List<CategoryModel>> getAllCategories() async {
//     try {
//       final snapshot = await _db.collection('Categories').get(); //--exact same with capital C
//       final list = snapshot.docs.map((document) => CategoryModel.fromSnapshot(document)).toList();
//       return list;

//     } on FirebaseException catch (e) {
//       throw TFirebaseException(e.code).message;
//     } on TPlatformException catch (e) {
//       throw TPlatformException(e.code).message;
//     } catch (e) {
//       throw 'Something went wrong. Please try again';
//     }
//   }

//   /// Get Sub Categories
  
//   /// Upload Categories to the Cloud Firebase
//   Future<void> uploadDummyData(List<CategoryModel> categories) async {
//   try {
//     // Upload all the Categories along with their Images
//     final storage = Get.put(TFirebaseStorageService()); //28:24

//     // Loop through each category
//     for (var category in categories) {
//       // Get ImageData link from the local assets
//       final file = await storage.getImageDataFromAssets(category.image);

//       // Upload Image and Get its URL
//       final url = await storage.uploadImageData('Categories', file, category.name);

//       // Assign URL to Category.image attribute
//       category.image = url;

//       // Store Category in Firestore
//       await _db.collection('Categories').doc(category.id).set(category.toJson());
//     }
//   } on FirebaseException catch (e) {
//     throw TFirebaseException(e.code).message;
//   } on TPlatformException catch (e) {
//     throw TPlatformException(e.code).message;
//   } catch (e) {
//     throw 'Something went wrong. Please try again';
//   }
// }




// }
