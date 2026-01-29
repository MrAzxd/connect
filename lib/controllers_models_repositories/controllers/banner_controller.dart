// import 'package:flutter_standard_ecommerce_app/controllers_models_repositories/models/banner_model.dart';
// import 'package:flutter_standard_ecommerce_app/controllers_models_repositories/repositories/banner_repository.dart';
// import 'package:flutter_standard_ecommerce_app/utils/popups/loaders_sncakbars.dart';
// import 'package:get/get.dart';

// class BannerController extends GetxController {
//   /// Variables
//   final isLoading = false.obs;
//   final carousalCurrentIndex = 0.obs;
//   final RxList<BannerModel> banners = <BannerModel>[].obs;

//   @override
//   void onInit() {
//     fetchBanners();
//     super.onInit();
//   }
  

//   /// Update Page Indicator
//   void updatePageIndicator(index) {
//     carousalCurrentIndex.value = index;
//   }

//   /// Fetch Banners
//   Future<void> fetchBanners() async {
//     try {
//       // Show loader while loading categories
//       isLoading.value = true;

//       // Fetch Banners
//       final bannerRepo = Get.put(BannerRepository());
//       final banners = await bannerRepo.fetchBanners();

//       // Assign Banners
//       this.banners.assignAll(banners);
//     } catch (e) {
//       // Handle errors
//       TLoaders.errorSnackBar(title: "Oh Snap!", message: e.toString());
//     } finally {
//       // Remove loader
//       isLoading.value = false;
//     }
//   }
// }