import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecomerce_app/data/services/firebase_storage_service.dart';
import 'package:ecomerce_app/features/shop/models/category_model.dart';
import 'package:ecomerce_app/features/shop/models/product_category_model.dart';
import 'package:ecomerce_app/utils/exceptions/firebase_exceptions.dart';
import 'package:ecomerce_app/utils/exceptions/platform_exceptions.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../features/shop/models/brand_category.dart';

class CategoryRepository extends GetxController {
  static CategoryRepository get instance => Get.find();

  /// Variables
  final _db = FirebaseFirestore.instance;

  /// Get all category
  Future<List<CategoryModel>> getAllCategories() async {
    try {
      final snapshot = await _db.collection('Categories').get();
      final list = snapshot.docs
          .map(
            (document) => CategoryModel.fromSnapshot(document),
          )
          .toList();
      return list;
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Get Sub Category
  Future<List<CategoryModel>> getSubCategories(String categoryId) async {
    try {
      final snapshot = await _db
          .collection('Categories')
          .where('ParentId', isEqualTo: categoryId)
          .get();
      final result = snapshot.docs
          .map(
            (e) => CategoryModel.fromSnapshot(e),
          )
          .toList();
      return result;
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  Future<void> uploadDummyBrandCategory(
      List<BrandCategory> brandCategory) async {
    try {
      // loop through each category
      for (var category in brandCategory) {
        // Storage category in fireStore
        await _db.collection('BrandCategory').doc().set(category.toJson());
      }
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  Future<void> uploadDummyProductCategory(
      List<ProductCategoryModel> productCategory) async {
    try {
      // loop through each category
      for (var category in productCategory) {
        // Storage category in fireStore
        await _db.collection('ProductCategory').doc().set(category.toJson());
      }
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Uploade Category to the Cloud Firebase
  Future<void> uploadDummyData(List<CategoryModel> categories) async {
    try {
      // Upload all the categories along with their image
      final storage = Get.put(FirebaseStorageService());

      // loop through each category
      for (var category in categories) {
        // Get image data link from th local assets
        final file = await storage.getImageDataFromAssets(category.image);
        // upload image and get it url
        final url =
            await storage.uploadeImageData('Categories', file, category.name);

        category.image = url;

        // Storage category in fireStore
        await _db
            .collection('Categories')
            .doc(category.id)
            .set(category.toJson());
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
