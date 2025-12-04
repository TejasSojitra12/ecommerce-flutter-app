import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecomerce_app/features/shop/models/review_model.dart';
import 'package:ecomerce_app/utils/exceptions/firebase_exceptions.dart';
import 'package:ecomerce_app/utils/exceptions/platform_exceptions.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';

class ReviewRepository extends GetxController {
  static ReviewRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _db.collection('ProductReviews');

  /// Stream of reviews for a product.
  Stream<List<ReviewModel>> streamReviewsForProduct(String productId) {
    return _collection
        .where('productId', isEqualTo: productId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ReviewModel.fromSnapshot(doc))
            .toList());
  }

  /// Get existing review for a (productId, userId) pair.
  Future<ReviewModel?> getUserReview({
    required String productId,
    required String userId,
  }) async {
    try {
      final docId = _docId(productId, userId);
      final doc = await _collection.doc(docId).get();
      if (!doc.exists) return null;
      return ReviewModel.fromSnapshot(doc);
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Submit a new review. Throws if user already reviewed this product.
  Future<void> submitReview(ReviewModel review) async {
    try {
      final docId = _docId(review.productId, review.userId);
      final docRef = _collection.doc(docId);
      final existing = await docRef.get();
      if (existing.exists) {
        throw 'You have already reviewed this product.';
      }
      await docRef.set(review.toJson());
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      rethrow;
    }
  }

  String _docId(String productId, String userId) => '${productId}_$userId';
}
