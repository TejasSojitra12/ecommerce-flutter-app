import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecomerce_app/features/shop/models/banner_model.dart';
import 'package:ecomerce_app/utils/exceptions/firebase_exceptions.dart';
import 'package:ecomerce_app/utils/exceptions/format_exceptions.dart';
import 'package:ecomerce_app/utils/exceptions/platform_exceptions.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../services/firebase_storage_service.dart';

class BannerRepository extends GetxController {
  static BannerRepository get instance => Get.find();

  /// Variables
  final _db = FirebaseFirestore.instance;

  /// Get all Order related to current user
  Future<List<BannerModel>> fetchBanner() async {
    try {
      final result = await _db
          .collection('Banners')
          .where('Active', isEqualTo: true)
          .get();
      return result.docs
          .map(
            (documentSnapshot) => BannerModel.fromSnapshot(documentSnapshot),
          )
          .toList();
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Uploade banner to the cloud fire base
  Future<void> uploadDummyData(List<BannerModel> banners) async {
    try {
      // Upload all the categories along with their image
      final storage = Get.put(FirebaseStorageService());

      // loop through each category
      for (var banner in banners) {
        // Get image data link from th local assets
        final file = await storage.getImageDataFromAssets(banner.imageUrl);
        // upload image and get it url
        final url = await storage.uploadeImageData('Banners', file, banner.id);

        banner.imageUrl = url;

        // Storage category in fireStore
        await _db.collection('Banners').doc(banner.id).set(banner.toJson());
      }
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }
}
