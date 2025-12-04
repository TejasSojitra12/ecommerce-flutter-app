import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecomerce_app/features/shop/models/barnd_model.dart';
import 'package:ecomerce_app/utils/exceptions/firebase_exceptions.dart';
import 'package:ecomerce_app/utils/exceptions/format_exceptions.dart';
import 'package:ecomerce_app/utils/exceptions/platform_exceptions.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../services/firebase_storage_service.dart';

class BrandRepository extends GetxController {
  static BrandRepository get instance => Get.find();

  /// -- variables
  final _db = FirebaseFirestore.instance;

  /// Get all Categories
  Future<List<BrandModel>> getAllBrand() async {
    try {
      final snapshot = await _db.collection('Brands').get();

      final result = snapshot.docs
          .map(
            (e) => BrandModel.fromSnapshot(e),
          )
          .toList();
      return result;
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Get Brands for Categories
  Future<List<BrandModel>> getBranForCategory(String categoryId) async {
    try {
      QuerySnapshot brandCategoryQuery = await _db
          .collection('BrandCategory')
          .where('categoryId', isEqualTo: categoryId)
          .get();

      List<String> brandIds = brandCategoryQuery.docs
          .map(
            (doc) => doc['brandId'] as String,
          )
          .toList();

      final brandsQuery = await _db
          .collection('Brands')
          .where(FieldPath.documentId, whereIn: brandIds)
          .limit(2)
          .get();

      List<BrandModel> brands = brandsQuery.docs
          .map(
            (doc) => BrandModel.fromSnapshot(doc),
          )
          .toList();

      return brands;
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Upload dummy data
  Future<void> uploadDummyData(List<BrandModel> brands) async {
    try {
      // Upload all the categories along with their image
      final storage = Get.put(FirebaseStorageService());

      // loop through each category
      for (var brand in brands) {
        // Get image data link from th local assets
        final file = await storage.getImageDataFromAssets(brand.image);
        // upload image and get it url
        final url = await storage.uploadeImageData('Brands', file, brand.id);

        brand.image = url;

        // Storage category in fireStore
        await _db.collection('Brands').doc(brand.id).set(brand.toJson());
      }
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      print(e);
      throw 'Something went wrong. Please try again';
    }
  }
}
