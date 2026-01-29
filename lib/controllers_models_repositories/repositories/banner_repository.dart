import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freelance_connect_fyp/controllers_models_repositories/models/banner_model.dart';
import 'package:freelance_connect_fyp/utils/exceptions/firebase_exceptions.dart';
import 'package:freelance_connect_fyp/utils/exceptions/format_exceptions.dart';
import 'package:freelance_connect_fyp/utils/exceptions/platform_exceptions.dart';
import 'package:get/get.dart';


class BannerRepository extends GetxController {
  static BannerRepository get instance => Get.find();

  /// Variables
  final db = FirebaseFirestore.instance;

  /// Get all banners related to the current user
  Future<List<BannerModel>> fetchBanners() async {
    try {
      final result = await db.collection('Banners').where('Active', isEqualTo: true).get();
      return result.docs.map((documentSnapshot) => BannerModel.fromSnapshot(documentSnapshot)).toList();
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on TPlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong while fetching Banners.';
    }
  }

  /// Upload Banners to the Cloud Firestore
  // ...

  
}