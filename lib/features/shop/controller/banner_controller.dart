import 'package:ecomerce_app/data/repositories/banners/banners_repository.dart';
import 'package:get/get.dart';

import '../../../utils/popups/loaders.dart';
import '../models/banner_model.dart';

class BannerController extends GetxController {
  // variables
  final isLoading = false.obs;
  final cursousalCurrentIndex = 0.obs;
  final bannerRepo = Get.put(BannerRepository());
  final RxList<BannerModel> banners = <BannerModel>[].obs;

  @override
  void onInit() {
    fetchBanners();
    super.onInit();
  }

  /// Update page navigatoer dot
  void updatePageIndecator(index) {
    cursousalCurrentIndex.value = index;
  }

  /// fetch Banners
  Future<void> fetchBanners() async {
    try {
      // show loader while loading categories
      isLoading.value = true;

      // fetch banners

      final banners = await bannerRepo.fetchBanner();

      // Assign Banners
      this.banners.assignAll(banners);
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      // Remove Loader
      isLoading.value = false;
    }
  }
}
