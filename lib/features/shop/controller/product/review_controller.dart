import 'dart:async';

import 'package:ecomerce_app/data/repositories/authentication/authentication_repository.dart';
import 'package:ecomerce_app/data/repositories/review/review_repository.dart';
import 'package:ecomerce_app/features/shop/models/review_model.dart';
import 'package:ecomerce_app/utils/popups/loaders.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ReviewController extends GetxController {
  ReviewController({required this.productId});

  final String productId;

  final ReviewRepository _reviewRepository = Get.put(ReviewRepository());
  final _authRepo = AuthenticationRepository.instance;

  final reviews = <ReviewModel>[].obs;
  final isLoading = false.obs;
  final RxDouble averageRating = 0.0.obs;
  final RxInt totalReviews = 0.obs;
  final Map<int, RxInt> ratingCounts = {
    1: 0.obs,
    2: 0.obs,
    3: 0.obs,
    4: 0.obs,
    5: 0.obs,
  };
  final RxBool userHasReviewed = false.obs;

  // Form fields
  final commentController = TextEditingController();
  final RxDouble userRating = 0.0.obs;

  StreamSubscription<List<ReviewModel>>? _subscription;

  @override
  void onInit() {
    super.onInit();
    _listenToReviews();
    _checkUserReview();
  }

  @override
  void onClose() {
    commentController.dispose();
    _subscription?.cancel();
    super.onClose();
  }

  String? get currentUserId => _authRepo.authUser?.uid;
  String? get currentUserName => _authRepo.authUser?.displayName;
  String? get currentUserPhoto => _authRepo.authUser?.photoURL;

  void _listenToReviews() {
    _subscription = _reviewRepository
        .streamReviewsForProduct(productId)
        .listen((event) {
      reviews.assignAll(event);
      _recalculateStats();
    });
  }

  Future<void> _checkUserReview() async {
    final uid = currentUserId;
    if (uid == null) return;
    try {
      final review = await _reviewRepository.getUserReview(
        productId: productId,
        userId: uid,
      );
      userHasReviewed.value = review != null;
    } catch (e) {
      // Swallow error; don't block UI.
    }
  }

  void _recalculateStats() {
    for (final entry in ratingCounts.entries) {
      entry.value.value = 0;
    }

    if (reviews.isEmpty) {
      averageRating.value = 0;
      totalReviews.value = 0;
      return;
    }

    double total = 0;
    for (final r in reviews) {
      total += r.rating;
      final key = r.rating.round().clamp(1, 5);
      ratingCounts[key]!.value++;
    }

    totalReviews.value = reviews.length;
    averageRating.value = total / reviews.length;
  }

  Future<void> submitReview() async {
    final uid = currentUserId;
    if (uid == null) {
      TLoaders.errorSnackBar(
        title: 'Not logged in',
        message: 'Please login to write a review.',
      );
      return;
    }

    if (userHasReviewed.value) {
      TLoaders.errorSnackBar(
        title: 'Already reviewed',
        message: 'You have already reviewed this product.',
      );
      return;
    }

    if (userRating.value <= 0) {
      TLoaders.errorSnackBar(
        title: 'Rating required',
        message: 'Please select a rating.',
      );
      return;
    }

    isLoading.value = true;
    try {
      final review = ReviewModel(
        id: '', // will be set via composed docId in repository
        productId: productId,
        userId: uid,
        userName: currentUserName ?? 'Anonymous',
        userAvatarUrl: currentUserPhoto,
        rating: userRating.value,
        comment: commentController.text.trim(),
        createdAt: DateTime.now(),
      );

      await _reviewRepository.submitReview(review);
      userHasReviewed.value = true;
      commentController.clear();
      userRating.value = 0;

      TLoaders.successSnackBar(
        title: 'Thank you!',
        message: 'Your review has been submitted.',
      );
    } catch (e) {
      TLoaders.errorSnackBar(
        title: 'Oh snap!',
        message: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
